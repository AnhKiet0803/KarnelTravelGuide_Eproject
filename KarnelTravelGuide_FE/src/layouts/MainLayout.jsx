
import { Outlet } from 'react-router-dom';
import Navbar from '../components/Navbar';
import Footer from '../components/Footer';
import KarnelAssistantWidget from '../components/KarnelAssistantWidget';

function MainLayout() {
    return (
        <>
            <Navbar />

            <main id="main-content">
                <Outlet />
            </main>

            <Footer />
            <KarnelAssistantWidget />
        </>
    );
}

export default MainLayout;
