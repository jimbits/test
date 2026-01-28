<script lang="ts">
  let email = '';
  let password = '';

  function handleSubmit() {
    // Handle login logic here
    console.log(`Logging in with email: ${email} and password: ${password}`);
  }
</script>

<form on:submit|preventDefault={handleSubmit}>
  <div>
    <label for="email">Email</label>
    <input id="email" type="email" bind:value={email} />
  </div>
  <div>
    <label for="password">Password</label>
    <input id="password" type="password" bind:value={password} />
  </div>
  <button type="submit">Log in</button>
</form>