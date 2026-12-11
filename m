Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015145;
	b=OLyqC4NdoywveUsrUSDst0J7mQ+qIE20HKTuKBaAyedVj6UOLXHh/98jLwsnmwdroAnK
	 t3G5BDsbrreiJq67yJ24lUJbgm6p2APeF0MCd69wL/MU9FJMJXapaHnauGrYQYXhjYFhs
	 QqXDKO2H+eloUzGKHrvHE5v0K2nlNwIToedUxIqrwc3EUQzB9C/WpA8UH1nPYHCm+eXBO
	 f+AvqtvlW4/uXR7ReYsxRZeOBNHC5ORwRQWAR0VK5gPQ1hNz7HdhKrXcvo2RE3qs9MICD
	 3u3lrE+ZBz3HIA2Q6qMKDhkzMROTqHu2HpqwMzIwb42SGjzo2nd65b0f0nTJ0h+xgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=admx7zHx0hw/v0tWrDXYmAGKGHOx9EgVnoL75MCDHS8=;
	b=h3+ymysMVEWpQcq+1cK7xU+70BYe8RiZNMrGZ78Wn4uG0scFkPTGg9V3IOlOe5S63Mkl
	 vsZSnTuh3tj1kZjq1xQaOSbzFZgjbb5KbyhWpXc1Qpc9yCC+x6jx9YDfLvJKB+HFcU/T9
	 rPY6sipOy2XulWA5EbqiocVHZvcvsLgVYnaLA9mUn9QRjqnjm0amqLlFu8RGc0Beq16Ux
	 LkksIloiWBI6HS/RBFN7pxYr0mot91hu2QPtfyJv/hDgGeUtGLzxTnT/HE0wlapaRjw9E
	 w+NSpmVqkXyyXDD9M9lJfRBnkufWk3WLzWo19ZrhP4J0lrZR4UjdMSu7btwvmpdo+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fa60f1LT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA6F606A31A;
	Fri, 11 Dec 2026 18:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fa60f1LT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C8A1F01562;
	Fri, 11 Dec 2026 18:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015145;
	bh=admx7zHx0hw/v0tWrDXYmAGKGHOx9EgVnoL75MCDHS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fa60f1LTebYsV+unjOsxvBkh6nDwk7SHCDS6/0YrnghEmEvLc48kAnV68iBl7UBKb
	 Yg7F5zi1NaO58tvZszy2gzlSuVz1J+UmWaHp1LSFtzlRTle9VhIfs8ILnTC4SA2VJH
	 B6OFAOJ38FCXnb98R1cnPjZJuqMcvIkcLJyZ1XLLvC9gtTQPt9tEQYdjpB2OFj4WnK
	 je2boYgQptxUoYRmsk2YygOPRQqZZzpJbjVfewyQlFD0zFZWGGiwH8ypTMYTLfocfn
	 KawyFodKRatoYoO9VCO5Hrd/HodtiAs/fIdm5Kfwxz5PlVjLOB/F2064eoLTfGzL1s
	 WbHWb6iMMqq6A==
Message-ID: <sashiko-outbox-264336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 19/31] KVM: arm64: Allow kvm_vcpu_pmu_resync_el0()
 to resync filters in process context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-20-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-20-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:52:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: quadratic PMU sysreg RMWs in
  kvm_vcpu_pmu_resync_el0()
- [Medium] KVM: arm64: redundant PMU EL0 sysreg RMWs under rq->lock on
  vCPU sched-out
- [Low] KVM: arm64: commit message misattributes
  kvm_vcpu_pmu_resync_el0() caller
--

commit 21b30da0406216183bed13b0aa71b2cd2ae8fccd
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Allow kvm_vcpu_pmu_resync_el0() to resync filters in process co=
ntext

This commit updates kvm_vcpu_pmu_resync_el0() to call
kvm_vcpu_pmu_restore_guest() directly when invoked outside interrupt
context, instead of returning early.

> When perf_pmu_resched_update() is
> invoked synchronously from process context during vCPU load/put to
> reschedule host events around guest-reserved counters,
> armv8pmu_enable_event() calls kvm_set_pmu_events() and
> kvm_vcpu_pmu_resync_el0() in process context.

[Severity: Low]
armv8pmu_enable_event() does not call kvm_vcpu_pmu_resync_el0(); it only
calls kvm_set_pmu_events() via armv8pmu_enable_event_counter().  The sole
caller of kvm_vcpu_pmu_resync_el0() is armv8pmu_start(), invoked through
perf_pmu_enable() -> armpmu_enable().

> diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
> index 8d8cfc71408db..4967e67b63989 100644
> --- a/arch/arm64/kvm/pmu.c
> +++ b/arch/arm64/kvm/pmu.c
> @@ -213,14 +213,17 @@ void kvm_vcpu_pmu_resync_el0(void)
>  {
>  	struct kvm_vcpu *vcpu;
> =20
> -	if (!has_vhe() || !in_interrupt())
> +	if (!has_vhe())
>  		return;
> =20
>  	vcpu =3D kvm_get_running_vcpu();
>  	if (!vcpu)
>  		return;
> =20
> -	kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
> +	if (in_interrupt())
> +		kvm_make_request(KVM_REQ_RESYNC_PMU_EL0, vcpu);
> +	else
> +		kvm_vcpu_pmu_restore_guest(vcpu);
>  }

[Severity: Medium]
Can calling kvm_vcpu_pmu_restore_guest() synchronously here turn
multi-counter emulated PMU updates into O(K^2 + K*H) PMU sysreg accesses?

On VHE hosts, per-counter perf calls such as perf_event_enable() run
locally in process context via event_function_call().  Each invokes
perf_pmu_enable() -> armv8pmu_start() -> kvm_vcpu_pmu_resync_el0(),
scanning all K guest and H host counters with a sysreg read-modify-write.

During a bulk reprogramming trap in kvm_pmu_reprogram_counter_mask() or
kvm_pmu_nested_transition(), each loop iteration now triggers up to three
full-mask scans in addition to the final kvm_vcpu_pmu_restore_guest()
call, degrading a single O(K + H) pass to O(K^2 + K*H) accesses per trap.

Since EL0 filtering has no effect while executing in host EL2 context,
could kvm_vcpu_pmu_resync_el0() unconditionally post
KVM_REQ_RESYNC_PMU_EL0 so updates coalesce into one pass before guest
entry?

[Severity: Medium]
Does this also perform redundant PMU EL0 filter read-modify-writes under
rq->lock when a vCPU task is scheduled out?

In prepare_task_switch(), perf_event_task_sched_out() runs under rq->lock
with IRQs disabled before fire_sched_out_preempt_notifiers() calls
kvm_sched_out() to clear kvm_running_vcpu.  When it reaches
kvm_vcpu_pmu_resync_el0(), kvm_get_running_vcpu() still returns the vCPU.

kvm_vcpu_pmu_restore_guest() then reprograms the EL0 filters for every
tracked guest and host counter inside the rq->lock critical section, only
for kvm_sched_out() -> vhe_vcpu_put() -> kvm_vcpu_pmu_restore_host() to
immediately undo those writes on the next line of prepare_task_switch().

The same redundant writes occur in vhe_vcpu_put() before
kvm_vcpu_pmu_restore_host() and in vhe_vcpu_load() before
kvm_vcpu_pmu_restore_guest().  Unconditionally posting
KVM_REQ_RESYNC_PMU_EL0 avoids these wasted sysreg accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D19
