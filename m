Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999719;
	b=5fqo0+AJzSliy0N9n1G7aHPkPIS6SyRZw/L0ZJfxadVgMfhhWErKvbPowhWg+4fii7vk
	 tHg8YTCkB7MW9Y6OAWigsBQ5PIov+sHxD+Eg7VKZTN11lEyGt6i+7dCtKFZGTNaIkF8O2
	 zzaEI09ygoGUDFMDBODvZMXUvDS5sEeDhNveCX6Cls95QUaSZuItQyCTzhOeH+Fz65pxO
	 ksncoyb4uIXAi1a/YFy+tzHffsZ6E4H0VH5jW68St4eKvaZkRgrAcYmRfJCz7IH9UuR9y
	 eyyz4SeXiKulhPkbD+lTraUnGva10NzOa7pDW1XhnBh5coyf0uId3SbZxF7Ur0gtHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RhuqejA3btdwVw/I9OhAXo9L+a+uT2OTL0sg8TEyqYU=;
	b=I/fBkV6gAjF4Kv9ojKiWX3LUS5rwLydfmKS+YUwgNjUcxEP6/hhv+oFpt9/4xJTWmmZO
	 9R/JHMEhQLHhL4ZNxILBsipygpLuDAUp1A6mTBq9Hnlh5D/I1kMtTYUHji0Ecfh+u1hbF
	 LeQosRyrciQ+7OLalYW5ZE2s7S/XvKV8OWkgptJRR9EqqrDMq8AkxTNe4Y3ruTzk1trga
	 1kzSJlym1e9bEw5XjDPURE9KRK+SzyIyGzhkMvHeMvcTQRjQB4u/yUbFxPt+7QhkZuYYz
	 DQuME3acUC+C/7dIevnhBpMH4YL2gdS8Bp8Pw40jW2rg7T8rPqzGt6EZwyKhQx1zJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/2ZhcpT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5978D606A31A;
	Wed, 23 Dec 2026 04:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/2ZhcpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3F3A1F000D9;
	Wed, 23 Dec 2026 04:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999719;
	bh=RhuqejA3btdwVw/I9OhAXo9L+a+uT2OTL0sg8TEyqYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F/2ZhcpTFMy0vwte255FFEWctnFagkDnlmX077ITjZNweDgWqm6TGivCrtK+pEyJt
	 V3/n5DlV3rgLA0vkH0wKZg76G6+I57UZDawwubRp8rtTx3cvCu6xkJJmgEgXKyeGFs
	 FdjxBFOmRrsBVnqlfblytOCVc2YID2aaxtfzkglCzBBipMmZMxgHsJ/xj0fBvR5wN6
	 KxlrLI+HDDgdarcOiOLgLdmFMT4XmUfAsM1mvOKVGtQBo74DfPXBaQE9/IpY6Lez2N
	 qpwQr6pWjZ0mpY9ZtbW/K3BzpRUHsIeYw7qt4+i+615gGHrBcH4Q5dgGUcx0sjNNIm
	 Pt/Tr5EwjCBtw==
Message-ID: <sashiko-outbox-285477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 41/86] KVM: arm64: pvm: Expose the virtual timer and
 its IRQ to userspace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-42-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-42-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:21:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: pvm: rv_timer_restore_counter() breaks parallel
  vCPU restore
- [Low] KVM: arm64: pvm: kvm_rv_timer_set_reg() returns raw -1 instead
  of -EINVAL
- [Low] KVM: arm64: stray no-op hunk moving KVM_CAP_COUNTER_OFFSET in
  arm.c
--

commit 7c9dfb2a74955b26e0f68e610cd1d7233012ff2b
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Expose the virtual timer and its IRQ to userspace

This patch exposes PVM's single per-vCPU timer to userspace through the
virtual timer registers and KVM_ARM_VCPU_TIMER_IRQ_VTIMER, hides the
physical timer aliases, and wires up KVM_ARM_SET_COUNTER_OFFSET and
counter restoration.

[ ... ]

> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 81f0dfae069fb..858b39e9a9987 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -430,7 +430,6 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, lon=
g ext)
>  	case KVM_CAP_PTP_KVM:
>  	case KVM_CAP_ARM_SYSTEM_SUSPEND:
>  	case KVM_CAP_IRQFD_RESAMPLE:
> -	case KVM_CAP_COUNTER_OFFSET:
>  	case KVM_CAP_ARM_WRITABLE_IMP_ID_REGS:
>  	case KVM_CAP_ARM_SEA_TO_USER:
>  	case KVM_CAP_PRE_FAULT_MEMORY:
> @@ -438,6 +437,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, lon=
g ext)
>  		break;
>  	case KVM_CAP_SET_GUEST_DEBUG2:
>  		return KVM_GUESTDBG_VALID_MASK;
> +	case KVM_CAP_COUNTER_OFFSET:
>  	case KVM_CAP_ARM_SET_DEVICE_ADDR:
>  		r =3D 1;
>  		break;

[Severity: Low]
Does moving KVM_CAP_COUNTER_OFFSET here have any functional effect?  Both
switch blocks end with r =3D 1; break;, so this looks like stray churn in
arch/arm64/kvm/arm.c that can be dropped.

> diff --git a/arch/arm64/kvm/pvm/rv_timer.c b/arch/arm64/kvm/pvm/rv_timer.c
> index 5fe4fa27bcc09..23952e01dd81a 100644
> --- a/arch/arm64/kvm/pvm/rv_timer.c
> +++ b/arch/arm64/kvm/pvm/rv_timer.c

[ ... ]

> @@ -48,6 +56,46 @@ static u64 rv_counter_read(void)
>  	return timecounter->cc->read(timecounter->cc);
>  }
> =20
> +static int rv_timer_restore_counter(struct kvm_vcpu *vcpu, u64 count)
> +{
> +	struct kvm *kvm =3D vcpu->kvm;
> +	struct kvm_vcpu *other;
> +	unsigned long i, j;
> +	int ret =3D -EBUSY;
> +
> +	lockdep_assert_held(&vcpu->mutex);
> +
> +	if (test_bit(KVM_ARCH_FLAG_VM_COUNTER_OFFSET, &kvm->arch.flags))
> +		return 0;
> +
> +	/*
> +	 * The vCPU ioctl already holds its own mutex. Use trylocks
> +	 * to exclude vCPU creation and concurrent vCPU ioctls.
> +	 */
> +	if (!mutex_trylock(&kvm->lock))
> +		return -EBUSY;
> +
> +	kvm_for_each_vcpu(i, other, kvm)
> +		if (other !=3D vcpu &&
> +		    !mutex_trylock_nest_lock(&other->mutex, &kvm->lock))
> +			goto out_unlock;
> +
> +	/* Each vCPU recomputes its timer on its next load. */
> +	WRITE_ONCE(kvm->arch.pvm_timer_offset, rv_counter_read() - count);
> +	ret =3D 0;
> +
> +out_unlock:
> +	kvm_for_each_vcpu(j, other, kvm) {
> +		if (ret && j =3D=3D i)
> +			break;
> +		if (other !=3D vcpu)
> +			mutex_unlock(&other->mutex);
> +	}
> +	mutex_unlock(&kvm->lock);
> +
> +	return ret;
> +}

[Severity: Medium]
Does trylocking kvm->lock and every other vCPU mutex in
rv_timer_restore_counter() break parallel per-vCPU register restoration?

Standard arm64 KVM updates the shared VM offset in arch_timer_set_user()
via timer_set_offset() using WRITE_ONCE() without taking kvm->lock or
other vCPU mutexes, and never returns -EBUSY.

Because kvm_vcpu_ioctl() holds vcpu->mutex across every vCPU ioctl, a VMM
restoring KVM_GET_REG_LIST registers concurrently across vCPU threads will
hit -EBUSY when one vCPU writes KVM_REG_ARM_TIMER_CNT while another runs
KVM_SET_ONE_REG.

If this -EBUSY return is intentional, Documentation/virt/kvm/devices/vcpu.r=
st
also omits it for KVM_SET_ONE_REG on KVM_REG_ARM_TIMER_CNT.

> @@ -235,6 +283,43 @@ void kvm_rv_timer_vcpu_put(struct kvm_vcpu *vcpu)
>  		kvm_rv_timer_blocking(vcpu);
>  }
> =20
> +int kvm_rv_timer_set_reg(struct kvm_vcpu *vcpu, u64 regid, u64 value)
> +{
> +	struct rv_timer_context *timer =3D vcpu_rv_vtimer(vcpu);
> +
> +	switch (regid) {
> +	case KVM_REG_ARM_TIMER_CTL:
> +		kvm_rv_timer_write(vcpu, timer, TIMER_REG_CTL, value);
> +		break;
> +	case KVM_REG_ARM_TIMER_CNT:
> +		return rv_timer_restore_counter(vcpu, value);
> +	case KVM_REG_ARM_TIMER_CVAL:
> +		kvm_rv_timer_write(vcpu, timer, TIMER_REG_CVAL, value);
> +		break;
> +
> +	default:
> +		return -1;
> +	}
> +
> +	return 0;
> +}
> +
> +u64 kvm_rv_timer_get_reg(struct kvm_vcpu *vcpu, u64 regid)
> +{
> +	switch (regid) {
> +	case KVM_REG_ARM_TIMER_CTL:
> +		return kvm_rv_timer_read(vcpu,
> +					 vcpu_rv_vtimer(vcpu), TIMER_REG_CTL);
> +	case KVM_REG_ARM_TIMER_CNT:
> +		return kvm_rv_timer_read(vcpu,
> +					 vcpu_rv_vtimer(vcpu), TIMER_REG_CNT);
> +	case KVM_REG_ARM_TIMER_CVAL:
> +		return kvm_rv_timer_read(vcpu,
> +					 vcpu_rv_vtimer(vcpu), TIMER_REG_CVAL);
> +	}
> +	return (u64)-1;
> +}

[Severity: Low]
Should the default branch in kvm_rv_timer_set_reg() return -EINVAL instead
of raw -1?

arch_timer_set_user() propagates the return value directly to userspace,
where -1 aliases -EPERM.  In kvm_rv_timer_get_reg(), (u64)-1 collides with
valid 64-bit counter or CVAL values; WARN_ON_ONCE(1) and returning 0 would
match kvm_rv_timer_read().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D41
