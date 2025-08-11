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
    public class CategoriesController : Controller
    {
        public ActionResult CategoriesList()
        {
            return View();
        }

        public ActionResult CategoriesDetails(int cateId)
        {

            return View(cateId);
        }

        public ActionResult CreateCategories()
        {
            return View();
        }


        public ActionResult EditCategories(int cateId)
        {

            return View(cateId);
        }
    }
}
