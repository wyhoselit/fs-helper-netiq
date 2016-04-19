using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;

namespace OdeToFood.Models
{
    public class RestaurantReview
    {
        [Key]
        public int ID { get; set; }
        public string Name { get; set; }
        public int Rating { get; set; }
    }
}