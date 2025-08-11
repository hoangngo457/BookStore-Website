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
    public class AuthorsController : Controller
    {
        public ActionResult AuthorList()
        {
            return View();
        }

        public ActionResult AuthorDetails(int authorId)
        {
            
            return View(authorId);
        }

        public ActionResult CreateAuthor()
        {
            return View();
        }

        
        public ActionResult EditAuthor(int authorId)
        {
            
            return View(authorId);
        }
    }
}
