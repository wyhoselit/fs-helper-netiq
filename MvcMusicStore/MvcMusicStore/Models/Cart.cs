using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;

namespace MvcMusicStore.Models
{
    public class Cart
    {

         //with the exception of the [Key] attribute for the RecordId property. 
        //Our Cart items will have a string identifier named CartID 
        //    to allow anonymous shopping, 
        //        but the table includes an integer primary key named RecordId. 
        //By convention, Entity Framework Code-First expects 
        //    that the primary key for a table named Cart will be either CartId or ID, 
        //        but we can easily override that via annotations or code if we want. 


        [Key]
        public int RecordId { get; set; }
        public string CartId { get; set; }
        public int AlbumId { get; set; }
        public int Count { get; set; }
        public System.DateTime DateCreate { get; set; }
        public virtual Album Album { get; set; }
    }
}