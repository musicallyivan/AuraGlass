// Draw the two ribbons at the display's native resolution.
const canvas = document.querySelector('canvas')
function drawWaves() {
  const scale = Math.min(devicePixelRatio, 2)
  canvas.width = canvas.clientWidth * scale
  canvas.height = canvas.clientHeight * scale
  const ctx = canvas.getContext('2d')
  ctx.scale(canvas.width / 1440, canvas.height / 500)
  ctx.globalCompositeOperation = 'lighter'
  for (const right of [false, true]) {
    ctx.save()
    if (right) {
      ctx.translate(1440, 0)
      ctx.scale(-1, 1)
    }
    const gradient = ctx.createLinearGradient(0, 0, 680, 0)
    gradient.addColorStop(0, right ? '#ae55ff' : '#525fff')
    gradient.addColorStop(.38, right ? '#703aff' : '#a557ff')
    gradient.addColorStop(1, '#645aff00')
    ctx.strokeStyle = gradient
    for (let i = 0; i < 140; i++) {
      const t = i / 140
      ctx.globalAlpha = .05 + .22 * (1-t)**4
      ctx.lineWidth = 1.4
      ctx.beginPath()
      ctx.moveTo(-20, (right ? 120 : 170) + 205*t)
      ctx.bezierCurveTo(180, 90 + 390*t, 265, 460 - 170*t, 680, 407 + 90*t)
      ctx.stroke()
    }
    ctx.restore()
  }
}
drawWaves()
window.addEventListener('resize', drawWaves)

const demo = document.querySelector('.demo')
if (demo) {
  const buttons = demo.querySelectorAll('button')
  for (const button of buttons) {
    button.onclick = () => {
      for (const item of buttons) item.setAttribute('aria-pressed', item === button)
      demo.style.setProperty('--accent', button.style.getPropertyValue('--color'))
    }
  }
  demo.querySelector('input').oninput = event => {
    demo.style.setProperty('--opacity', event.target.value + '%')
  }
}

const copy = document.querySelector('#copy')
if (copy) {
  const command = document.querySelector('#command')
  const status = document.querySelector('[role="status"]')
  copy.onclick = async () => {
    try {
      await navigator.clipboard.writeText(command.textContent)
      status.textContent = 'Comando copiado'
    } catch {
      command.focus()
      window.getSelection().selectAllChildren(command)
      status.textContent = 'Pulsa Ctrl+C para copiar la selección.'
    }
  }
}
