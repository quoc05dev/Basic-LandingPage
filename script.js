// AURA Sneaker - Pure JavaScript Interactions

document.addEventListener('DOMContentLoaded', () => {
    // 1. Mobile Menu Toggle
    const mobileToggle = document.getElementById('mobile-toggle');
    const navMenu = document.getElementById('nav-menu');

    if (mobileToggle && navMenu) {
        mobileToggle.addEventListener('click', () => {
            navMenu.classList.toggle('active');
        });

        // Close menu when clicking links
        document.querySelectorAll('.nav-link').forEach(link => {
            link.addEventListener('click', () => {
                navMenu.classList.remove('active');
            });
        });
    }

    // 2. Demo Action Notification (Mock Plan Selection)
    const demoBtns = document.querySelectorAll('.demo-btn');
    const toast = document.getElementById('toast');
    const toastMessage = document.getElementById('toast-message');

    demoBtns.forEach(btn => {
        btn.addEventListener('click', (e) => {
            e.preventDefault();
            const planName = btn.getAttribute('data-plan') || 'sản phẩm';
            
            showToast(`Bạn đã chọn gói ${planName}! (Chế độ xem trước UI)`);
        });
    });

    function showToast(message) {
        if (!toast || !toastMessage) return;
        toastMessage.textContent = message;
        toast.classList.add('show');

        setTimeout(() => {
            toast.classList.remove('show');
        }, 3500);
    }

    // 3. Header Scroll Background Accent
    const header = document.getElementById('header');
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            header.style.padding = '12px 0';
            header.style.backgroundColor = 'rgba(11, 15, 23, 0.95)';
        } else {
            header.style.padding = '20px 0';
            header.style.backgroundColor = 'rgba(11, 15, 23, 0.85)';
        }
    });
});
