using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Mvc;
using BookStore_Web.Models;

namespace BookStore_Web
{
    public class PublishersController : Controller
    {
        

        public ActionResult ListPublisher()
        {
            return View();
        }

       
        public ActionResult CreatePublisher()
        {
            return View();
        }

        
        public ActionResult Edit(int publisherId)
        {
            
            return View(publisherId);
        }

        

    }
}
