/* Author:
Ajax
*/

$(document).ready(function () {
    $("#loading").ajaxStart(function () {
        $(this).show();
    });

    $("#loading").ajaxStop(function () {
        $(this).hide();
    });

    $.ajaxSetup({
        cache: false,
        error: function (x, e) {
            if (x.status == 0) {
                $('error').html('You are offline!!\n Please Check Your Network.');
            } else if (x.status == 404) {
                $('error').html('Requested URL not found.');
            } else if (x.status == 500) {
                $('error').html('Internal Server Error.');
            } else if (e == 'parsererror') {
                $('error').html('Error.\nParsing JSON Request failed.');
            } else if (e == 'timeout') {
                $('error').html('Request Time out.');
            } else {
                $('error').html('Unknown Error.\n' + x.responseText);
            }
            $("#error").dialog({
                height: 140,
                modal: true
            });
        }
    });
});