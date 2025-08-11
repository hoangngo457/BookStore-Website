using BookStore_Web.Models;
using System.Linq;
using System.Net;
using System.Web.Mvc;

namespace BookStore_Web
{
    public class ClientLayoutController : Controller
    {
        private Book_StoreEntities db = new Book_StoreEntities();

        public ActionResult Home()
        {
            return View();
        }

        public PartialViewResult SachMoiPartial()
        {
            return PartialView(db.Books.OrderByDescending(n => n.IdBook).ToList());
        }

        public ActionResult Shop()
        {
            return View();
        }

        public ActionResult About()
        {
            return View();
        }

        public ActionResult Contact()
        {
            return View();
        }

        //GET: Register

        public ActionResult Register()
        {
            return View();
        }
        

        public ActionResult Login()
        {
            return View();
        }


        public ActionResult ChangePassword() 
        {
            return View();
        }

        

        public ActionResult UserInfo()
        {
            return View();
        }

       
    }
}