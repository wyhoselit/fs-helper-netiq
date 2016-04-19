using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace NetIQWebAPP.Infrasturcture
{
    public static class MyHelpers
    {
        public static MvcHtmlString Image(this HtmlHelper helper,
            string src,
            string altText,
            UrlHelper url,
            string align = null ,
            string valign = null,
            string width = null,
            string height = null,
            string border = null
            )
        {
            var builder = new TagBuilder("img");
            builder.MergeAttribute("src", url.Content(src) );
            builder.MergeAttribute("alt", altText);
            if(align != null)
            builder.MergeAttribute("align", align);
            if(valign != null)
            builder.MergeAttribute("valign", valign);
            if (width != null)
                builder.MergeAttribute("width", width);
            if (height != null)
                builder.MergeAttribute("height", height);
            if (border != null)
                builder.MergeAttribute("border", border);

            return MvcHtmlString.Create(builder.ToString(TagRenderMode.SelfClosing));

        }

    }
}