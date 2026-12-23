Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999720;
	b=P5sjzcQDkQRP3lY361QA3/ExkEcOibfgs61aIIVP1L+jP2RWNM7Fs0ZYImESh+O9VB2G
	 +I98nGoNRNoIJWWeutwUHgXtUlc3hFUEh/MiCL2ypHwyPgQKYAhgNJUUXKrgTTwpyFQzP
	 riTkwkDgBxyyEmlmwyJsyqDasd2QbwTyniI119uXMwyDQgda69FSrWIKloV1h0fs9RxSf
	 BCfa2n1bzS/82knh6rCxFKU3K35/5IfblH8lPdWP2gehX0zPhSzYB12KP9ZhpAG3wsu6R
	 klv9CsGGfTi/eesIroqN07mxr7cc8MuMRsqnQrUfQlMEwtSsAd9XT93oIfhdeMoAB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6kGDm3fzKbZJCtZ+cZo8Ea4ht8U/bJ0h4rQ/ixshAjc=;
	b=HNscvro/l+jRa33VGsnC6j+PAM2vHVCiyO581FPjDIxowv3vn0WP5G7j1vAgsopexD6y
	 0SRZJsDEumYVLiEB1o5ybVGIv4d3EftzaEd9AefbsCNqQ6+HXIRemdjNqD+WCmectZ4bO
	 r0b5sU1AXu9n2MqwfUytKZoLOsW2NAAbkKFmU5nnSU88u9bU0dyA59zPVnXq8BU3bJXSO
	 K42LOfp3WJx+hgxGqaxETrfpKlc5DeN3FhxFBsTDBJiOAXUnDYmxfIvr1AFmGhqjDQqOq
	 6k0PTSpEMWnQuGeW+Qn+eOhutNnGClJuwhIs/spWOvb0XBNM+Gqa558AFDq56o7kHkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjqfsgQ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FE6606A334;
	Wed, 23 Dec 2026 04:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjqfsgQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4DF41F000D9;
	Wed, 23 Dec 2026 04:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999719;
	bh=6kGDm3fzKbZJCtZ+cZo8Ea4ht8U/bJ0h4rQ/ixshAjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KjqfsgQ3627ljQzz6XJTHsLVqopLmyjfu82iY1Y2aTwU7K+eKgk5CBQCatSk9V/MO
	 fkAgwjB2D9F1yx9FWrIPcGOgf22rdPeBC2zrMsQvpi+DSh2iTZTGGp9ej20nsJYYZl
	 6xadYLXCHevRSNArIXu7k8r443mmqgN1j4Np1vnhTJws36jBsFozJtGRbX0/zRHyBw
	 aouZsfOJtRl0s/oL2Gg1ajH0lEaWwV7hmWDR1eTno4FMl9xvA9peLE6uNx4pFi0Uq7
	 hABIQWmdfLajMwpvIMkvZ/DxEnoBJiOvF85amsYKed2GR/N5C32SvzhKD2cT1Gr9h7
	 97FN2+6W57jiA==
Message-ID: <sashiko-outbox-285478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 39/86] KVM: arm64: pvm: Handle WFx traps and virtual
 timer wakeups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-40-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-40-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:21:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: pvm: deadlock cancelling ctx->hrtimer in
  kvm_rv_timer_vcpu_put()
- [Medium] KVM: arm64: pvm: u64 overflow in kvm_counter_compute_delta()
  timer wrap
--

commit 243e82267b0407b663bc9b0c842832405bc8b414
Author: Tong Lu <lutong14@huawei.com>

KVM: arm64: pvm: Handle WFx traps and virtual timer wakeups

This commit handles WFx traps for PVM guests by checking for wakeup
conditions before forwarding EL0 traps to EL1, injecting UNDEF for WFxT,
and arming a background hrtimer when a vCPU blocks in WFI.

> diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
> index 8a29e523f8f8c..5fe4fa27bcc09 100644
> --- a/arch/arm64/kvm/pvm/rv_timer.c
> +++ b/arch/arm64/kvm/pvm/rv_timer.c

[ ... ]

> @@ -161,6 +171,47 @@ void kvm_rv_timer_vcpu_load(struct kvm_vcpu *vcpu)
>  	rv_timer_emulate(ctx);
>  }
> =20
> +static enum hrtimer_restart kvm_bg_timer_expire(struct hrtimer *hrt)
> +{
> +	struct rv_timer_cpu *timer;
> +	struct kvm_vcpu *vcpu;
> +	u64 ns;
> +
> +	timer =3D container_of(hrt, struct rv_timer_cpu, bg_timer);
> +	vcpu =3D timer->vtimer.vcpu;
> +
> +	/*
> +	 * Check that the timer has really expired from the guest's
> +	 * PoV (NTP on the host may have forced it to expire
> +	 * early). If we should have slept longer, restart it.
> +	 */
> +	ns =3D kvm_rv_timer_compute_delta(&timer->vtimer);
> +	if (unlikely(ns)) {
> +		hrtimer_forward_now(hrt, ns_to_ktime(ns));
> +		return HRTIMER_RESTART;
> +	}
> +
> +	kvm_vcpu_wake_up(vcpu);
> +	return HRTIMER_NORESTART;
> +}

[Severity: Medium]
Can kvm_rv_timer_compute_delta() overflow and return 0 while the guest's
virtual timer deadline is still in the future?

kvm_counter_compute_delta() passes the unbounded 64-bit cycle delta
(val - now) directly to cyclecounter_cyc2ns(), which multiplies by
cc->mult without overflow protection.  Because
__clocksource_update_freq_scale() caps the overflow-free range at 600
seconds, any delta above 2^64 / cc->mult (~18-37 minutes) wraps modulo
2^64.

When the wrapped value shifts down to 0, kvm_bg_timer_expire() wakes the
vCPU prematurely and kvm_hrtimer_expire() spuriously asserts the virtual
timer IRQ while now < cval.  Clamping the cycle delta (or using
mul_u64_u32_shr()) and re-checking cval <=3D now on expiry would avoid
this.

[ ... ]

> @@ -169,7 +220,19 @@ void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
>  	if (unlikely(!timer->enabled))
>  		return;
> =20
> +	/*
> +	 * Cancel soft timer emulation, because the only case where we
> +	 * need it after a vcpu_put is in the context of a sleeping VCPU, and
> +	 * in that case we already factor in the deadline for the virtual
> +	 * timer when scheduling the bg_timer.
> +	 *
> +	 * In any case, we re-schedule the hrtimer for the virtual timer when
> +	 * coming back to the VCPU thread in kvm_timer_vcpu_load().
> +	 */
>  	soft_timer_cancel(&ctx->hrtimer);
> +
> +	if (kvm_vcpu_is_blocking(vcpu))
> +		kvm_rv_timer_blocking(vcpu);
>  }

[Severity: High]
Can cancelling ctx->hrtimer here deadlock when a blocking vCPU schedules
out?

soft_timer_start() arms ctx->hrtimer with unpinned HRTIMER_MODE_ABS_HARD,
so timer migration can run kvm_hrtimer_expire() on a sibling CPU sharing
LLC while the vCPU thread is switching out on CPU0:

CPU0                                 CPU1 (<hardirq>)
__schedule()
  lock(rq0->lock) [IRQs off]
  prev->on_rq =3D 0 (on_cpu =3D=3D 1)
  prepare_task_switch()
    kvm_sched_out()
      ...
      kvm_rv_timer_vcpu_put()
        hrtimer_cancel(&ctx->hrtimer)
          <-- spins for CPU1         kvm_hrtimer_expire()
                                       kvm_rv_timer_update_irq()
                                         kvm_vgic_inject_irq()
                                           ...
                                           try_to_wake_up(prev)
                                             smp_cond_load_acquire(
                                               &prev->on_cpu, !VAL)
                                               <-- spins forever

When cpu_rq(0)->nr_running > 0 on the same LLC, ttwu_queue_wakelist()
returns false and CPU1 spins on prev->on_cpu while holding prev->pi_lock.
CPU0 holds rq0->lock with IRQs disabled and cannot reach finish_task()
until kvm_hrtimer_expire() returns, resulting in a two-CPU hard lockup
triggerable by a guest looping virtual timer programming and WFI.

Pinning ctx->hrtimer with HRTIMER_MODE_ABS_PINNED_HARD or cancelling it
before schedule() in kvm_arch_vcpu_blocking() avoids this deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D39
