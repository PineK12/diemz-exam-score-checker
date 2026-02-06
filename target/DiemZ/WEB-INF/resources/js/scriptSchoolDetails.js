let isScrolling = false;

function scrollImgs(direction) {
	if (isScrolling) return;

	const container = document.getElementById('imageScroll');
	const img = container.querySelector('img');
	const scrollAmount = img.offsetWidth + 20;

	isScrolling = true;
	container.scrollBy({
		left: direction * scrollAmount,
		behavior: 'smooth'
	});

	// Chờ animation hoàn tất (~300ms), sau đó cho phép scroll tiếp
	setTimeout(() => {
		isScrolling = false;
	}, 1000);
}