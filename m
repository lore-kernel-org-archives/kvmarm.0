Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015567;
	b=43fnlMbccjaACe+HE/eJHZJJMzmI/CdHVA/FltS1ysJdD7RoORtQBCD0AFim1cb8I4L+
	 2jfHr0GAEdwbgLYeBZAC+0ASknAAFcM0F14b9oeihSA/eyWAG16JtG88IjofQqSKjm0FH
	 PKN+Dyv0UmJlM/k/0yAGcJMITwE4hUkPvoYXblW1JNCpr9Z3k4QBVrQM0ys3H5UombqyG
	 gTTS2zpMlrMccIBRhJs6qZVJq9meLtHikNbX8kXQwpU6EMd+Obu6cIpvpOH/xLd0TWeMN
	 7CeHWK81KnKmQn8W/UxPpRcu8fbBjxuCtMWxbgOWt94O+gi1xn3jiaH8JjKFSgyaOmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CmkhwEIfyUP0TOqFhCzcOMvuOPFxH+Zkqtnx5vEHY3A=;
	b=RlrIK9tU4Wn+QCLYLCFThKnMCSRR9mBWUy+B/PswSZHfa0L5Gb19w8okBGDEPAGkUfSQ
	 sLetFib1m+Xq9JyeONyO5nFi6xhXP/V4andd7rxQlJFadg9IX0lI61FltTlTLgt5f01G3
	 /XFb8eUIDGiaXd0W19TOTE5tSj40Z8qMWfDa1YYk1oNmbhYg+g+EAvqbLSslbXepmyNLe
	 XETET2/i6YqzAJNl9iuUHTrDcxwy9QyfYjhrJjCvwfQLxIq9PqTrSN0Cy4FxiZfIqjEaF
	 GKa+MNvcFanqVDvAz41P5R1Ja3IiKwMu8J6IAwc8yv1kdhIKlyeFwbfUlmTDZcOdLiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlEe6NZ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B427A606A31D;
	Fri, 11 Dec 2026 18:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlEe6NZ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06D8C1F01562;
	Fri, 11 Dec 2026 18:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015567;
	bh=CmkhwEIfyUP0TOqFhCzcOMvuOPFxH+Zkqtnx5vEHY3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mlEe6NZ2Z7LC3WqffSTFrzOB0P+regcAjHeXz24mPQib3rfXl+GoeSTVVlna+yG4N
	 ZP+/piI+0NYXive0wOe9bIDjTn4n94T7vBR2G1lxw/A6lcsI02O/iiSzaC1KToeUzH
	 GDK2yR7BPJ9slOUbupmeIhMGTCwgLcLjaJXLYhOIsQgkOkk0Irs1p/Pic3HN4aKykh
	 2NWKiFPUj0cxNi4ixrfPw92QArVHlXHZ/NAaUE6pAGco+rxhgUqSgk2PLE0+rTfN+v
	 daUr9gExddkbeV3ZFI1EgzyKM6n3hS/rTrBG7oMHc407ho51gWDzoEJ7C1/H9lYU1m
	 I73zUUvpOBcWA==
Message-ID: <sashiko-outbox-264349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 20/31] KVM: arm64: Apply dynamic guest counter
 reservations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-21-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-21-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:59:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: perf_cgroup_switch() fails pinned events before
  kvm_pmu_put()
--

commit 86fb3af466337a6944e26e05ac000e27477ad2ca
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Apply dynamic guest counter reservations

This commit reserves and releases guest PMU counters dynamically in
kvm_pmu_load() and kvm_pmu_put(), updating the per-CPU counter mask and
rescheduling host perf events on collision or after squeezing a host event.

> diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
> index f941f1d377d6f..082e0e1d05c3c 100644
> --- a/arch/arm64/kvm/pmu-direct.c
> +++ b/arch/arm64/kvm/pmu-direct.c

[ ... ]

> @@ -611,7 +680,26 @@ void kvm_pmu_put(struct kvm_vcpu *vcpu)
>  	/* Save pending guest hardware and IRQ/NMI-latched overflows. */
>  	kvm_pmu_drain_pending_ovf(vcpu);
> =20
> +	if (release_counters)
> +		kvm_pmu_set_guest_counters(pmu, 0);
>  	local_irq_restore(flags);
> +	preempt_enable();
> +}

[Severity: Medium]
Can releasing guest counters here permanently put an incoming task's pinned
cgroup perf events into PERF_EVENT_STATE_ERROR?

In prepare_task_switch(), perf_event_task_sched_out() runs before
fire_sched_out_preempt_notifiers().  When a partitioned-PMU vCPU is
preempted, perf_cgroup_switch() calls ctx_sched_in() for the incoming task's
cgroup while cpuc->cntr_mask still excludes the guest's counters.

If armpmu_add() fails, merge_sched_in() disables the pinned event and sets
PERF_EVENT_STATE_ERROR.  The subsequent perf_pmu_resched_update() from
kvm_sched_out() -> kvm_pmu_put() cannot recover it because merge_sched_in()
skips events in error state, so counting stops until userspace re-enables i=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D20
