document.querySelector('form').addEventListener('submit', function(e) {
	const input = document.getElementById('bar').value.trim();
	if (input === "") {
		e.preventDefault(); // Ngăn gửi form
		Swal.fire({
			icon: 'warning',
			title: 'Chưa nhập tên trường!',
			text: 'Vui lòng nhập tên trường trước khi tìm kiếm!',
			confirmButtonText: 'OK',
			confirmButtonColor: '#3085d6'
		});
	}
});

function toggleMenu() {
	const nav = document.querySelector('.header nav');
	nav.classList.toggle('active');
}