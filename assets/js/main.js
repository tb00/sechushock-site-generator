document.addEventListener('DOMContentLoaded', function () {
  customElements.whenDefined('pagefind-modal').then(function () {
    var trigger = document.getElementById('q');
    var modal = document.getElementById('search-modal');

    if (trigger && modal) {
      trigger.addEventListener('click', function () {
        modal.open();
      });
    }
  });
});
