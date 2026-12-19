<script>
  const drawer = select('d-drawer');

  dSPA.targets = ['main'];
  dSPA.transitions = {
    beforeSwap(oldNode, meta) {
      return drawer.open();
    },
    afterSwap(newNode, meta) {
      return drawer.close();
    },
  };
</script>