$(document).ready(function () {
    $(':checkbox').live('click', function () {
        var type = $(this).attr('id');
        var id = $(this).attr('ref');
        var ischeck = $(this).is(':checked');

        $.ajax({
            type: 'POST',
            url: updateMaillistUrl,
            data: {
                id: id,
                type: type,
                ischeck: ischeck
            },
            dataType: "json",
            success: function (data) {
                // successful request; do something with the data
                if (!data.Status) {
                    var tag = $("<div></div>");
                    errmsg = "<span class = 'error'> " + data.Message + "</span>" + "<span>" + data.ExceptionMessage + "</span>";

                    tag.html(errmsg).dialog({ modal: true }).dialog('open');
                    window.log(data.Message);
                }
            },
            error: function () {
                // failed request; give feedback to user
            }
        });
    });
    /* Create an array with the values of all the checkboxes in a column */
    $.fn.dataTableExt.afnSortData['dom-checkbox'] = function (oSettings, iColumn) {
        var aData = [];
        $('td:eq(' + iColumn + ') input', oSettings.oApi._fnGetTrNodes(oSettings)).each(function () {
            aData.push(this.checked === null ? "0" : (this.checked == true ? "1" : "0"));
        });
        return aData;
    }
});