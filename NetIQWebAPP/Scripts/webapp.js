function GetPath(url) {
    return removeHash(fullPath + url);
}
function removeHash(url) { return url.replace(/#(.*)$/, ""); }

function debug(s) {
    current = new Date();
    if ($('input[name=debug]').val().length > 0) {
        $('#log').show();
        $('#log').append(current.getHours() + ":" + current.getMinutes() + ":" + current.getSeconds() + " " + s + "<BR />");
        $('#log').animate(
                    {
                        scrollTop: $('#log').prop("scrollHeight")
                    },
                    500
                ); 
    }
}

function datetoString( d, s) {
   // if (typeof(d) == Date) {
    return $.datepicker.formatDate("yy" + s + "mm" + s + "dd", d);
       // return d.getFullYear() + s + (d.getMonth() + 1) + s + d.getDate();
//    }
//    else {
//        return d;
//    }
}