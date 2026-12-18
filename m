Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606657;
	b=sWf1oi9I2LjEq1rerL0/VCrgYy/yxnGhTdiEoIY0iUhg4GU4mZZVvuZivY3bPcByQRFl
	 B2hG/Wsx7zod7VfGZeIzGZOp7+MY2Ol00SAZhbsHSvCkObziW1PP7UcNqmVJgjudngxEJ
	 96658Q0s6jXAtcwDJKyhwIotTtvq3yYM/38XT8GN2fW7NTlY9evSVqNjCEn0ROVCluKmF
	 aV+W1ULAUk0y297l5ebru98zLI3Akb3uo150prdsZy0L2J3SqJsFmNYz8F8zScmEi4/7p
	 GAygSFB13hGMCNLJvvUxPLTwor6YsB4I9c/flMQDM9UNxXXfcvVgPgAcX2ydrqJJKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VoJFFCCTQZEM2FAeGcd49a9Zdy3ikdalpcYXeo5DZDw=;
	b=oW4DfhUSGVMhmr4cLbdJ2OeZun2haUxHZW/+BR2eicY8DzAABHRtdZ9bsH7u1HRL/xwr
	 IZeWposVT6cc/1ynEAnybWdASwaVO/X3o5UjY7DMgBeP6LlXW0cs60UzWNOToNESm96uh
	 ZVuaFxPdWuWkLB2ef4eR5LyS/iWtziJytQRdTOTA6Hf8/DM4/WRIU0HF4ATRWrbAPM/AS
	 Eg64gvtxCmvDeP9UqicW8mlKuRxaM9R8h8Gt5m/KdOwMukoAbYa2VntLzm9HWH9WCNGKq
	 6DeW8UsKY5QhDuO4tX6WERqy/ff03WASLJKlIiQhZ4cXAX3RQaXlFCJuuFUfDRk5lZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+oBCnfU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991C1606A6A8;
	Fri, 18 Dec 2026 15:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+oBCnfU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13BC61F000DB;
	Fri, 18 Dec 2026 15:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606657;
	bh=VoJFFCCTQZEM2FAeGcd49a9Zdy3ikdalpcYXeo5DZDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V+oBCnfU2lFvH1hTY73w8eAhfR41keyhKGHiVe12v5mzXRTFGRW7W0rrTRt2WZlaq
	 bQv++gp1AKbnWN5QF2Mq1Hztn6NxY/UmrC1Hsrcm/rNyDZV2Exrw757DncvLpl3IK4
	 1/7I4roRGAjmGP8ZvMzEwR2EFamVEbLqQHp5OKd6a3ucYnoQUG4V+TnB3gfT2r4OM7
	 t0joh9TyWf7SqLucRbz3p4kQtFccl5rP00KXkEHGljuSTDYy2HvEib/jW6dUfP6Rw4
	 /8VV9OdJZ+PQZhNcTUykHYpNvP+6I3yJVM1auYlSOu6TXoC9dFNHHzV2uEm3mZMSKF
	 SIXlIGDiP/5Gw==
Message-ID: <sashiko-outbox-277992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] KVM: arm64: Use KVM_REQ_UNBLOCK as WFI exit method
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Zyngier" <maz@kernel.org>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
Cc: "Oliver Upton" <oupton@kernel.org>
In-Reply-To: <20261218145455.3631025-7-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
 <20261218145455.3631025-7-maz@kernel.org>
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
Date: Fri, 18 Dec 2026 15:10:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: __vgic_reload() leaves GICv5 doorbells armed on
  disable
--

commit a8b3c3cbf025baf25f23d1ef9c2f5f75839d309a
Author: Sascha Bischoff <sascha.bischoff@arm.com>

KVM: arm64: Use KVM_REQ_UNBLOCK as WFI exit method

This commit consumes KVM_REQ_UNBLOCK in check_vcpu_requests() so running
vCPUs do not leave it pending, and adds __vgic_reload() to reload vGIC
state across vCPUs, unblocking halted vCPUs when the vGIC is enabled.

> diff --git a/arch/arm64/kvm/vgic/vgic.c b/arch/arm64/kvm/vgic/vgic.c
> index 82008e1e2909b..9da77357ce604 100644
> --- a/arch/arm64/kvm/vgic/vgic.c
> +++ b/arch/arm64/kvm/vgic/vgic.c
> @@ -1271,6 +1271,29 @@ void __vgic_put(struct kvm_vcpu *vcpu, bool enteri=
ng_wfi)
>  	}
>  }
> =20
> +void __vgic_reload(struct kvm *kvm)
> +{
> +	const struct vgic_dist *vgic =3D &kvm->arch.vgic;
> +	unsigned int request =3D KVM_REQ_RELOAD_GIC;
> +
> +	/*
> +	 * On enable, queue reload without a kick, then broadcast UNBLOCK
> +	 * once so WFI'd vCPUs leave the halt loop before reloading.  On
> +	 * disable, reload alone is sufficient.
> +	 */
> +	if (vgic->enabled) {
> +		struct kvm_vcpu *vcpu;
> +		unsigned long i;
> +
> +		kvm_for_each_vcpu(i, vcpu, kvm)
> +			kvm_make_request(KVM_REQ_RELOAD_GIC, vcpu);
> +
> +		request =3D KVM_REQ_UNBLOCK;
> +	}
> +
> +	kvm_make_all_cpus_request(kvm, request);
> +}

[Severity: Medium]
Does skipping KVM_REQ_UNBLOCK on disable leave GICv5 doorbells armed for
blocked vCPUs?

When a GICv5 vCPU enters WFI via kvm_vcpu_wfi() while vgic->enabled is
true, vgic_v5_put() arms the hardware doorbell (ICH_CONTEXTR_EL2_DB).

If another vCPU later disables the virtual IRS, __vgic_reload() sends
only KVM_REQ_RELOAD_GIC.  Because kvm_vcpu_check_block() does not check
that request, a blocked vCPU stays in kvm_vcpu_halt() and never re-runs
vgic_v5_put() to disarm the doorbell.

An arriving SPI or LPI then fires the doorbell and sets db_fired while
the IRS is disabled.  kvm_vgic_vcpu_pending_irq() checks db_fired before
vgic->enabled and __vgic_load() does not clear it, causing spurious WFI
wakeups and false KVM_SYSTEM_EVENT_WAKEUP exits from kvm_vcpu_suspend().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218145455.3631=
025-1-maz@kernel.org?part=3D6
