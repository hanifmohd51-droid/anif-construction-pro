import './style.css';
export const metadata={title:'ANIF Construction Pro V4.4',description:'Construction quantity and project workspace',manifest:'/manifest.webmanifest',icons:{apple:'/icon192.png',icon:'/icon192.png'},appleWebApp:{capable:true,title:'ANIF PRO'}};
export const viewport={width:'device-width',initialScale:1,themeColor:'#101e32'};
export default function Layout({children}){return <html lang="en"><body>{children}</body></html>}
