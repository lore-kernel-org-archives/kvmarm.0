Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999844;
	b=pFVMqYplPCfET5GNkXkev8HZRYpInHpf+mnuDxYFeRupKrT3bpMRbYP8rJVSYs9pIRqy
	 Mm0UXulCk1YsEgCZ9Fi/JL/jTmJ0vtf+8qZjMGRAXc6f671HmO+UWnDf8psp3ybg9eYLH
	 pQL6KJOpfzqcCaCfLygdv94ApRDu64os6jzGRXH7qK1CllWm8spzSaGW+njdWZr/hfzXQ
	 CYl/JYhUyGtbbzACI3uEEqB7tgBpagQVrafEr1G/poevdMnpuYLVuDFFWXj6IKZN4utNl
	 JwapHrUnqh9KxjBELEOmo2C4C8aFhL/xqaE8r5z/SqOdpjDP1NIjrD5SDemJk8OSeEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7AuYKO9S/f44Dt8feiFsz+WfpiEocq5Ie00ozETD4z0=;
	b=NDbE0ycEzDf6XgXSWU0FFvtqFgqmUQdGHNOQtlumuVWmxAx3hPaLuxZP2XvqbeXyq6M/
	 TmPdBnF2+Ee2pt8X0odhEjWfyvrvp62Vs1be4qAYFAXEeG4bRWYvW4XUgSmHQmn+sI1nS
	 c0k0DdSMqbMhs1TeOVEen6gCInsxe9HdrdjvXl71zHRHTatQq+/bvA/A8PexNrDUpW22N
	 4VA0BzxjgVNfwgNypAAC5F34g6j6ylQllT4ZC4sygZVqFLryvEeaBJoAOjs3UP/x4Tvt3
	 6zpxxIT3EK0AUz8Zv7yjICWNyxYv43kFbXD//K3GxGdEP1ZMHgF569EHmvf/KNS2L8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coew3tZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85E2606A333;
	Wed, 23 Dec 2026 04:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=coew3tZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5602B1F000D9;
	Wed, 23 Dec 2026 04:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999844;
	bh=7AuYKO9S/f44Dt8feiFsz+WfpiEocq5Ie00ozETD4z0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=coew3tZywX/gyRh/lS6N3oZrEjRzZfLgxO7Jt0kIxwd2TIiOFYAQZ8j/KsoPiEEk3
	 PY9PGsK0bl57AFVxncCc2u8HyTy6FS9VYFiWeKZXWz/2ND1FgdPwo1UXd/TKuII8qe
	 7+AE3QBh87h4xJKjkvrbKZB0N4DnzSn6/mNSJufaBA34+m0/+ScHdj3EBN/YqOc8Ze
	 ZF0OzDbvqlbSt5GHLA6Ncj3WMUB+O2ZbIEcGjgIgcgA710Zve1EqZuQDR/OGpT/NPc
	 IXXq9DFgD3SmIhZjYQX8gaNpyUipjtkWgjgbUMXXlh97nlcENn0WNTBuM27LGsKSGP
	 vL65eWUJaPDMw==
Message-ID: <sashiko-outbox-285482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 38/86] KVM: arm64: pvm: Back the guest virtual timer
 with an hrtimer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-39-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-39-jiangkunkun@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:24:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] KVM: arm64: deadlock between kvm_rv_timer_vcpu_put() and remote
  hrtimer wakeup
- [High] KVM: arm64: overflow and zero-delta truncation in
  kvm_counter_compute_delta()
- [Low] KVM: arm64: redundant irq update and counter read in
  kvm_rv_timer_vcpu_load()
--

commit 1d35149103e2b38b0e631f2e5b550607b6bf9039
Author: Tong Lu <lutong14@huawei.com>

KVM: arm64: pvm: Back the guest virtual timer with an hrtimer

This commit adds an hrtimer-backed virtual timer implementation for PVM
mode using a VM-wide counter offset, and routes the arm64 arch_timer
hooks to it when PVM mode is active.

> diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
> new file mode 100644
> index 0000000000000..8a29e523f8f8c
> --- /dev/null
> +++ b/arch/arm64/kvm/pvm/rv_timer.c
> @@ -0,0 +1,450 @@

[ ... ]

> +static void soft_timer_start(struct hrtimer *hrt, u64 ns)
> +{
> +	hrtimer_start(hrt, ktime_add_ns(ktime_get(), ns),
> +		      HRTIMER_MODE_ABS_HARD);
> +}

[Severity: High]
Can arming ctx->hrtimer without HRTIMER_MODE_PINNED deadlock the host
when a vCPU blocks?

On SMP hosts with NO_HZ timer migration enabled, an unpinned hrtimer can
migrate and expire on a remote CPU.  When the guest executes WFI and
blocks via kvm_vcpu_block(), __schedule() holds rq->lock with interrupts
disabled and P->on_cpu set while calling kvm_sched_out() ->
kvm_rv_timer_vcpu_put() -> soft_timer_cancel(&ctx->hrtimer):

CPU0 (vCPU task P)                 CPU1 (<hardirq>)
------------------                 ----------------
__schedule()
  lock(&rq0->lock) [IRQs off]
  deactivate_task(P) [P->on_cpu=3D1]
  prepare_task_switch()
    kvm_sched_out()
      kvm_rv_timer_vcpu_put()
        hrtimer_cancel()           kvm_hrtimer_expire()
          [spins for callback]       kvm_rv_timer_update_irq()
                                       kvm_vgic_inject_irq()
                                         kvm_vcpu_kick()
                                           try_to_wake_up(P)
                                             smp_cond_load_acquire(
                                               &P->on_cpu, !VAL)
                                               <-- spins forever

If CPU1 sees P->on_rq set, it spins on rq0->lock instead; otherwise,
when CPU0 and CPU1 share cache and rq0 has runnable tasks,
try_to_wake_up() spins on P->on_cpu.  Both CPUs then deadlock with
rq0->lock held and IRQs disabled, triggering a hard lockup.

Pinning ctx->hrtimer with HRTIMER_MODE_ABS_PINNED_HARD (or cancelling
without spinning in sched_out) would avoid the cross-CPU wait.

[ ... ]

> +void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
> +{
> +	struct rv_timer_cpu *timer =3D vcpu_rv_timer(vcpu);
> +	struct rv_timer_context *ctx =3D vcpu_rv_vtimer(vcpu);
> +
> +	if (unlikely(!timer->enabled))
> +		return;
> +
> +	/*
> +	 * Update the timer output so that it is likely to match the
> +	 * state we're about to restore. If the timer expires between
> +	 * this point and the register restoration, we'll take the
> +	 * interrupt anyway.
> +	 */
> +	kvm_rv_timer_update_irq(vcpu,
> +				kvm_rv_timer_should_fire(ctx),
> +				ctx);
> +
> +	rv_timer_emulate(ctx);
> +}

[Severity: Low]
Is the unconditional kvm_rv_timer_update_irq() call here redundant with
rv_timer_emulate()?

rv_timer_emulate() immediately evaluates kvm_rv_timer_should_fire()
again and updates the vGIC only when ctx->irq.level changes.  Calling
kvm_rv_timer_update_irq() first adds an extra counter read and takes
irq->irq_lock in kvm_vgic_inject_irq() on every vCPU load.

[ ... ]

> +static u64 kvm_counter_compute_delta(struct rv_timer_context *timer_ctx,
> +				     u64 val)
> +{
> +	u64 now =3D rv_counter_read() - rv_timer_get_offset(timer_ctx);
> +
> +	if (now < val) {
> +		u64 ns;
> +
> +		ns =3D cyclecounter_cyc2ns(timecounter->cc,
> +					 val - now,
> +					 timecounter->mask,
> +					 &timer_ctx->ns_frac);
> +		return ns;
> +	}
> +
> +	return 0;
> +}

[Severity: High]
Can a large guest-controlled cycle delta overflow cyclecounter_cyc2ns()
or truncate to 0 while now < val?

cyclecounter_cyc2ns() multiplies (val - now) * cc->mult in 64-bit
arithmetic, while __clocksource_update_freq_scale() only keeps
conversion overflow-free up to 600 seconds.  A far-future CNTV_CVAL_EL0
wraps to a small or zero delta, causing premature host hrtimer wakeups.

Zero can also be returned while now < val via wraparound or right-shift
truncation of sub-nanosecond deltas on >1 GHz counters.  Because
kvm_hrtimer_expire() treats ns =3D=3D 0 as expiration without checking
cval <=3D now, it asserts the PPI while read_rv_timer_ctl() clears ISTATUS.

A Linux guest timer_handler() then sees ISTATUS clear, returns IRQ_NONE,
and EOIs the interrupt while the line remains high, causing a
level-triggered IRQ storm until the guest disables the timer PPI.

Clamping large cycle deltas before cyclecounter_cyc2ns() and checking
cval <=3D now (or returning at least 1 ns when now < val) in
kvm_hrtimer_expire() would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D38
