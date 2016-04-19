
/**
 * addEvent written by Dean Edwards, 2005
 * with input from Tino Zijdel
 *
 * http://dean.edwards.name/weblog/2005/10/add-event/
 **/
function addEvent(element, type, handler) {
	// assign each event handler a unique ID
	if (!handler.$$guid) handler.$$guid = addEvent.guid++;
	// create a hash table of event types for the element
	if (!element.events) element.events = {};
	// create a hash table of event handlers for each element/event pair
	var handlers = element.events[type];
	if (!handlers) {
		handlers = element.events[type] = {};
		// store the existing event handler (if there is one)
		if (element["on" + type]) {
			handlers[0] = element["on" + type];
		}
	}
	// store the event handler in the hash table
	handlers[handler.$$guid] = handler;
	// assign a global event handler to do all the work
	element["on" + type] = handleEvent;
};
// a counter used to create unique IDs
addEvent.guid = 1;

function removeEvent(element, type, handler) {
	// delete the event handler from the hash table
	if (element.events && element.events[type]) {
		delete element.events[type][handler.$$guid];
	}
};

function handleEvent(event) {
	var returnValue = true;
	// grab the event object (IE uses a global event object)
	event = event || fixEvent(window.event);
	// get a reference to the hash table of event handlers
	var handlers = this.events[event.type];
	// execute each event handler
	for (var i in handlers) {
		this.$$handleEvent = handlers[i];
		if (this.$$handleEvent(event) === false) {
			returnValue = false;
		}
	}
	return returnValue;
};

function fixEvent(event) {
	// add W3C standard event methods
	event.preventDefault = fixEvent.preventDefault;
	event.stopPropagation = fixEvent.stopPropagation;
	return event;
};
fixEvent.preventDefault = function() {
	this.returnValue = false;
};
fixEvent.stopPropagation = function() {
	this.cancelBubble = true;
};

// end from Dean Edwards


/**
 * Creates an Element for insertion into the DOM tree.
 * From http://simon.incutio.com/archive/2003/06/15/javascriptWithXML
 *
 * @param element the element type to be created.
 *				e.g. ul (no angle brackets)
 **/
function createElement(element) {
	if (typeof document.createElementNS != 'undefined') {
		return document.createElementNS('http://www.w3.org/1999/xhtml', element);
	}
	if (typeof document.createElement != 'undefined') {
		return document.createElement(element);
	}
	return false;
}

/**
 * "targ" is the element which caused this function to be called
 * from http://www.quirksmode.org/js/events_properties.html
 **/
function getEventTarget(e) {
	var targ;
	if (!e) {
		e = window.event;
	}
	if (e.target) {
		targ = e.target;
	} else if (e.srcElement) {
		targ = e.srcElement;
	}
	if (targ.nodeType == 3) { // defeat Safari bug
		targ = targ.parentNode;
	}

	return targ;
}

//http://weblogs.asp.net/ssargent/archive/2007/01/25/selectsinglenode-and-firefox.aspx

if (!window.ActiveXObject) {

	Element.prototype.selectNodes = function(sXPath) {

	var oEvaluator = new XPathEvaluator();

	var oResult = oEvaluator.evaluate(sXPath, this, null, XPathResult.ORDERED_NODE_ITERATOR_TYPE, null);

	var aNodes = new Array();

		if (oResult != null) {

		var oElement = oResult.iterateNext();

		while(oElement) {

		aNodes.push(oElement);

		oElement = oResult.iterateNext();

		}

	}

	return aNodes;

}

Element.prototype.selectSingleNode = function(sXPath) {

	var oEvaluator = new XPathEvaluator();

	  // FIRST_ORDERED_NODE_TYPE returns the first match to the xpath.

	var oResult = oEvaluator.evaluate(sXPath, this, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);

		if (oResult != null) {

		return oResult.singleNodeValue;

		} else {

		return null;

		}              

	}

}

//http://www.thescripts.com/forum/thread153551.html
function getInnerText (node) {
	if (typeof node.textContent != 'undefined') {
	return node.textContent;
	}
	else if (typeof node.innerText != 'undefined') {
	return node.innerText;
	}
	else if (typeof node.text != 'undefined') {
	return node.text;
	}
	else {
		switch (node.nodeType) {
		case 3:
		case 4:
		return node.nodeValue;
		break;
		case 1:
		case 11:
		var innerText = '';
		for (var i = 0; i < node.childNodes.length; i++) {
		innerText += getInnerText(node.childNodes[i]);
		}
		return innerText;
		break;
		default:
		return '';
		}
	}
}
