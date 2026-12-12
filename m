Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036926;
	b=mFXobXwjk4IdDCHpFpvVE4TIbgqGsYs9WsAH4Dq57/4ypUoxykv43BlAkc1wciCEiXlg
	 mYXYHX+j9x2GTsn6JB9lqlc34D7yqpvka8DGvy/CwsXHEJbShqtfZmsjtPidZG24TovGw
	 xMy154B6DMw0nYhBXHu6mYPunnFe8GjewdxO93Qcwcf1+oEfu0taoLqbnJMj+vhZ2K/pU
	 b/qxJgQziN+yIUrAgZ+xaiSR2mgdHOyNw7cyNKJpu4yAfK4acO3e4Fz9R+Tboe8FQMif6
	 SbX+RF9LhTuAD3Gj0t4YWOdKdnzivLyQH7XqiVsPqTfoOHk3lSRVI+seLi1lxegXtFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yWkgHIUPCfL3uwrVpIKdMkrV3ndYe2tSALQo7UB0UCU=;
	b=py7WqQqh4J61DVv2M9+zUGk3eYuSfZ+cpM+3FUy3sWnbzPvmZ3CiTF8Ydl7qG6MNb6f5
	 r4h3pq55bJOhJ/ZJyl2aEwJYi2KBl7NsbStqeNh2nasO3mL9bpjAAuz+RqVg0q24fdJp+
	 rDzd7ijCU+r6M25hII7JTTDeBnBk6xZ6ziWhEpQNVt13KjtTdt4pNCoH6uZSgKWIR/a34
	 SDd3Grj/WRn5A/8em54B19B3q3gLwlFC2EOiXYH266DL0t1Ry1+h4cAuOxBpK0mKuX9sz
	 o9o/yUXuFy9FMhTNQfiQFSysXoiN1O9qDFT/JJz98Vht3q1unR43MhB1U9NaeEbFNMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7Y9zNS6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97BC606A31A;
	Sat, 12 Dec 2026 00:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7Y9zNS6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135E51F00936;
	Sat, 12 Dec 2026 00:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036926;
	bh=yWkgHIUPCfL3uwrVpIKdMkrV3ndYe2tSALQo7UB0UCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E7Y9zNS6cdIXXsvAY7mKzUzWaDafBMDhG8vb2JBVnUpRVHMryTyomTC+dzCV/+EwT
	 OeWLMrxBranDE4d5ebGb6WN2By8ZtcLSkhdP5L1xeQXSQAZuvIvCxcxj3AWeVBNqXe
	 WZHhmGvwkOshYVF0+IQjlRIVzILfqnIygE6R8Lw4jd6RpADBN5d/pvkiQzTiIa7NUF
	 7tB72/iRPN4UrrFb/oY/DFyGoCzLO3o7wqf/I/2fa+VXGjBo54Amzcgk9QMVdWtt7q
	 vtgBZx6GMLe+N+08pm0iiUtxY0hxDZwkmfiPnKNfmXvxCJkSUZi4nwcxhVXD/AbfLj
	 RdkeyEhuzFuLA==
Message-ID: <sashiko-outbox-264828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] KVM: arm64: gic-v5: Don't make the vPE resident
 while in WFI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia He" <justin.he@arm.com>
Cc: kvmarm@lists.linux.dev, linux-rt-devel@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261212004250.1405546-3-justin.he@arm.com>
References: <20261212004250.1405546-1-justin.he@arm.com>
 <20261212004250.1405546-3-justin.he@arm.com>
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
Date: Sat, 12 Dec 2026 00:55:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: gic-v5: vgic_v5_load() IN_WFI skip breaks IRSEN
  doorbell reload
--

commit 5be4e3a8d68efb43a9279c69e825d270f6d43cb6
Author: Jia He <justin.he@arm.com>

KVM: arm64: gic-v5: Don't make the vPE resident while in WFI

This commit updates vgic_v5_load() to return early when IN_WFI is set,
keeping the vPE non-resident across schedule-ins while a vCPU is halted in
WFI.

> diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
> index 91810fbd99afa..e27467b41c47e 100644
> --- a/arch/arm64/kvm/vgic/vgic-v5.c
> +++ b/arch/arm64/kvm/vgic/vgic-v5.c
> @@ -1171,13 +1171,8 @@ void vgic_v5_load(struct kvm_vcpu *vcpu)
>  	u16 vm =3D vgic_v5_vm_id(vcpu->kvm);
>  	u16 vpe =3D vgic_v5_vpe_id(vcpu);
> =20
> -	/*
> -	 * On the WFI path, vgic_load is called a second time. The first is when
> -	 * scheduling in the vcpu thread again, and the second is when leaving
> -	 * WFI. Skip the second instance as it serves no purpose and just
> -	 * restores the same state again.
> -	 */
> -	if (cpu_if->gicv5_vpe.resident)
> +	/* Preserve any doorbell request across schedule-ins during WFI. */
> +	if (cpu_if->gicv5_vpe.resident || vcpu_get_flag(vcpu, IN_WFI))
>  		return;
> =20
>  	kvm_call_hyp(__vgic_v5_restore_vmcr_apr, cpu_if);

[Severity: Medium]
Does skipping vgic_v5_load() while IN_WFI is set prevent a blocked vCPU from
updating its doorbell state when GICV5_IRS_CR0.IRSEN changes?

Unlike vgic_v4_put(), vgic_v5_put() only requests a doorbell when
vgic.enabled is true.  When another vCPU enables the IRS,
vgic_v5_mmio_write_irs_misc() raises KVM_REQ_RELOAD_GICv5 without
KVM_REQ_UNBLOCK, waking the vCPU without exiting kvm_vcpu_check_block():

vCPU0                                  vCPU1
kvm_vcpu_wfi() (vgic.enabled =3D=3D false)
  vgic_v5_put() -> resident =3D false,
                   no doorbell
  kvm_vcpu_halt() -> schedule()
                                       vgic_v5_mmio_write_irs_misc()
                                         vgic.enabled =3D true
                                         kvm_make_all_cpus_request(
                                           KVM_REQ_RELOAD_GICv5)
  kvm_sched_in() -> vgic_v5_load()
    IN_WFI set -> returns early
  kvm_vcpu_check_block() -> returns 0
  schedule()
    kvm_sched_out() -> vgic_v5_put()
      !resident -> returns early       <-- doorbell never requested

Because KVM_REQ_RELOAD_GICv5 is only handled in check_vcpu_requests() after
kvm_vcpu_wfi() returns, vCPU0 goes back to sleep with no doorbell requested.
Subsequent SPIs or LPIs then fail to wake it from WFI because
vgic_v5_spi_queue_irq_unlock() relies on the hardware doorbell.

On the reverse 1 -> 0 IRSEN transition, an already-armed doorbell is never
cleared, letting db_handler() and kvm_vgic_vcpu_pending_irq() spuriously
wake the vCPU while the IRS is disabled.

Raising KVM_REQ_UNBLOCK alongside KVM_REQ_RELOAD_GICv5 on IRSEN transitions
would allow blocked vCPUs to exit kvm_vcpu_halt() and process the reload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212004250.1405=
546-1-justin.he@arm.com?part=3D2
