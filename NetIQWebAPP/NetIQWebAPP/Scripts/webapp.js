function GetPath(url) {
    return removeHash(fullPath + url + '?' + Math.random() * 99999);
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

function datetoString(d, s) {
    return $.datepicker.formatDate("yy" + s + "mm" + s + "dd", d);
}