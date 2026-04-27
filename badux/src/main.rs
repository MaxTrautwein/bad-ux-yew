use yew::prelude::*;
use yew_router::prelude::*;

pub mod pages;

use crate::pages::login::Login;
use crate::pages::register::Register;
use crate::pages::delete::Delete;
use crate::pages::captcha::Captcha;
use crate::pages::home::Home;

pub fn route_meta(route: &Route) -> (&'static str, &'static str) {
    match route {
        Route::Home => ("Home", "Overview"),
        Route::Login => ("Login", "Login"),
        Route::Register => ("Register", "Register"),
        Route::Delete => ("Delete", "Delete"),
        Route::Captcha => ("Captcha", "Captcha"),

    }
}

#[derive(Routable, PartialEq, Eq, Clone, Debug)]
pub enum Route {
    #[at("/login")]
    Login,
    #[at("/register")]
    Register,
    #[at("/delete")]
    Delete,
    #[at("/captcha")]
    Captcha,
    #[at("/")]
    Home,
}


#[component]
pub fn App() -> Html {
    html! {
        <BrowserRouter>
            <main>
                <Switch<Route> render={switch} />
            </main>
        </BrowserRouter>
    }
}

fn switch(routes: Route) -> Html {
    html! {
        // Add braces around the match statement
        {
            match routes {
                Route::Home => html! { <Home /> },
                Route::Login => html! { <Login /> },
                Route::Register => html! { <Register /> },
                Route::Delete => html! { <Delete /> },
                Route::Captcha => html! { <Captcha /> },
            }
        }
    }
}

fn main() {
    wasm_logger::init(wasm_logger::Config::new(log::Level::Trace));
    yew::Renderer::<App>::new().render();
}