Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612481;
	b=3jag/ptmS+4Mv2hut8qF3MnAuaqpBrkCOeHLuuFe0+r1F/dTxQssKE1tgu8nFZ/D5Kdo
	 HpGm6L42jw8OPY/XMRkVLMfCO1083qWGNa78cg5iL/IhTxohfnaof5syQV/vOe4jA5ODB
	 zOcU2XI4BdmsRhOtA8YPmaJXywSqhJzSPdqUzG2mtuy1odlg73EokZUH2W8gafEvKPtMI
	 Pl7rxCTgYU78VWxvlhLXr0pTQCPsuxsOu64E2pQRG7X9emCJzptcdMe2+AImdevcAYFTU
	 Nyhs0VRfMJ0ghakrDk3YmRhBpGq9m4s5fbnAH+dxayXk9JvtAix7ZJAr4MkqrYg3ejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612481;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3ckJVWcGY+mDVkMsCyiFGPCUANvdSe98BYPWbdAmbas=;
	b=M2DerI0PcRLka/nk1krDneJ7pKKndhB3wkh0nafbBaF15jEVXVAA+OkcLvNs0UpMlnUP
	 kVeAqtcj/F/J4YvaCf5vR4nYTuotcKpOuZMcEl/zX0WrZ2M8KbQLtU11bfVYlP8LRu9qw
	 q5EfiS1mdfnjMwu9rqkOLWHYZDU2eHw+69u6SRhqmcujtMdZE2EknQTlNI4t/8GMxozMt
	 Iy2RHk5zp2Ef2CBj+DQ/FOUgckFXZP4kkAYVG9D1DQaDroS8Pp0Y25L78QjHCcyLIxyla
	 23Amq4G6coDpggSo6MYwSIbNhsASZP24j8Dw1OUKcSsntOK4iSoBBqKsWwxC7cmtDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uhly3myq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11B79606A68C;
	Fri, 18 Dec 2026 16:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B79606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uhly3myq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B7BAA1476;
	Fri, 18 Dec 2026 08:47:56 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B0EF63F86F;
	Fri, 18 Dec 2026 08:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612479; bh=GfnBec1ju9XqZo23q2K4AnvTbxOpEZYos68go4Bdopo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=uhly3myqthuFhi+0Qf9LA1KTQm4BfiugNmroIxknD3/iB9+YEnpvWWtxwI7waXwwW
	 J2oSSVvdD2o4m0M3sJCcMorSmxoIYIUcfsuCUkTR8Yc9H0+7qMzwpHjB5v9XkEpwlH
	 wvxG+408pMXUSWChURlp40ZiYcQ0/SzHHrA8zS50=
Message-ID: <a5c09326-d587-4b5a-9be2-bdf03ad3079b@arm.com>
Date: Fri, 18 Dec 2026 16:47:57 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
 unsupported
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261218-kvm-vgicv5-fixes-v2-0-99358ca7fa6b@arm.com>
 <20261218-kvm-vgicv5-fixes-v2-9-99358ca7fa6b@arm.com>
 <sashiko-outbox-278117@kernel.org>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <sashiko-outbox-278117@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 15:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] KVM: arm64: KVM_CAP_IRQFD_RESAMPLE advertised on GICv5-only
>    and no-VGIC hosts
> - [Low] KVM: arm64: missing read ordering in kvm_arch_irqfd_allowed()
> - [Low] KVM: arm64: data race on no_irqfd_resample in
>    kvm_vm_ioctl_check_extension()
> - [Low] KVM: arm64: missing load ordering in kvm_arch_irqfd_allowed()
> --
> 
> commit 4e746b820e056bce49d6fc8f7316c3cecf811725
> Author: Sascha Bischoff <sascha.bischoff@arm.com>
> 
> KVM: arm64: vgic-v5: Report irqfd resampling as unsupported
> 
> This commit records no_irqfd_resample on VGICv5 creation, uses it to report
> KVM_CAP_IRQFD_RESAMPLE per VM, and rejects resampling irqfds in
> kvm_arch_irqfd_allowed().
> 
>> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
>> index 6db64bf201feb..1c748492a4bbd 100644
>> --- a/arch/arm64/kvm/arm.c
>> +++ b/arch/arm64/kvm/arm.c
>> @@ -410,6 +410,9 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
>>   	case KVM_CAP_IRQCHIP:
>>   		r = vgic_present;
>>   		break;
>> +	case KVM_CAP_IRQFD_RESAMPLE:
>> +		r = !kvm || !kvm->arch.vgic.no_irqfd_resample;
>> +		break;
> 
> [Severity: Medium]
> Should KVM_CAP_IRQFD_RESAMPLE return 1 on hosts that cannot create a
> resampling-capable VGIC?

This adds in complexity that isn't needed. KVM supports resample on 
arm64, so until a vgic is created that remains true. After creating a 
vgic it might be unsupported. Why add this pointless complexity?

> 
> On a native-only GICv5 host without ARM64_HAS_GICV5_LEGACY, vgic_v5_probe()
> registers only KVM_DEV_TYPE_ARM_VGIC_V5, and on hosts with !vgic_present no
> in-kernel VGIC can be created at all.  In both cases, querying
> KVM_CAP_IRQFD_RESAMPLE on /dev/kvm (where kvm is NULL) or on a VM fd before
> KVM_CREATE_DEVICE returns 1 even though KVM_IRQFD with
> KVM_IRQFD_FLAG_RESAMPLE statically fails for every VM.
> 
> Gating the capability on host support for a resampling-capable VGIC (such as
> vgic_present and VGIC_V2 or vgic_host_has_gicv3()) in addition to
> (!kvm || !kvm->arch.vgic.no_irqfd_resample) would avoid advertising a
> statically unsupported mode.  Commit "KVM: selftests: Check irqfd resampling
> capability on VGICv5" also asserts that the /dev/kvm and pre-VGIC VM queries
> return 1 and would need adjusting for GICv5-only hosts.
> 
> [Severity: Low]
> Can this unlocked read of kvm->arch.vgic.no_irqfd_resample race with
> kvm_vgic_create()?
> 
> kvm_vm_ioctl() handles KVM_CHECK_EXTENSION without holding kvm->lock or
> kvm->arch.config_lock, while another thread running
> KVM_CREATE_DEVICE(KVM_DEV_TYPE_ARM_VGIC_V5) writes no_irqfd_resample = true
> in kvm_vgic_create().  Under CONFIG_KCSAN, these concurrent unmarked accesses
> trigger a data race report.
> 
> Pairing WRITE_ONCE() in kvm_vgic_create() with READ_ONCE() here avoids the
> data race.

A previously discussed, this is pointless. If userspace wants to shoot 
itself in a foot by racing with itself, then so be it.

> 
> [ ... ]
> 
>> @@ -1131,6 +1133,19 @@ bool kvm_arch_intc_initialized(struct kvm *kvm)
>>   	return vgic_initialized(kvm);
>>   }
>>   
>> +bool kvm_arch_irqfd_allowed(struct kvm *kvm, struct kvm_irqfd *args)
>> +{
>> +	/*
>> +	 * Plain irqfds work with all VGIC models. Resampling needs an
>> +	 * interrupt deactivation notification, which VGICv5 cannot
>> +	 * readily provide.
>> +	 */
>> +	if (!(args->flags & KVM_IRQFD_FLAG_RESAMPLE))
>> +		return true;
>> +
>> +	return !kvm->arch.vgic.no_irqfd_resample;
>> +}
> 
> [Severity: Low]
> Does kvm_arch_irqfd_allowed() need read ordering against
> kvm_arch_intc_initialized()?
> 
> kvm_irqfd_assign() calls kvm_arch_intc_initialized() and then
> kvm_arch_irqfd_allowed() with no locks held and before entering irq_srcu:
> 
> CPU0                            CPU1
> kvm_vgic_create()
>    no_irqfd_resample = true
> vgic_init()
>    dist->initialized = true
>                                  kvm_irqfd_assign()
>                                    kvm_arch_intc_initialized()
>                                      reads initialized == true
>                                    kvm_arch_irqfd_allowed()
>                                      reads no_irqfd_resample == false
>                                      <-- bypasses -EINVAL
> 
> On arm64, the conditional branch between reading initialized and reading
> no_irqfd_resample does not enforce load-load ordering, and LTO can also
> reorder plain loads.  A racing thread can therefore register a resampling
> irqfd on a VGICv5 VM whose resamplefd will never be signaled.
> 
> Pairing smp_store_release(&dist->initialized, true) in vgic_init() with
> smp_load_acquire() in vgic_initialized() (along with WRITE_ONCE()/READ_ONCE()
> on no_irqfd_resample) closes this ordering gap.

As above, this would be the result of userspace racing against things it 
is doing itself. This would be bad software.

> 
> [ ... ]
> 
>> diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
>> index 7050e274b7420..0ae1ed7cd210f 100644
>> --- a/arch/arm64/kvm/vgic/vgic-init.c
>> +++ b/arch/arm64/kvm/vgic/vgic-init.c
>> @@ -217,6 +217,9 @@ int kvm_vgic_create(struct kvm *kvm, u32 type)
>>   		 * time they will be correct.
>>   		 */
>>   		kvm_timer_init_vm(kvm);
>> +
>> +		/* VGICv5 doesn't notify KVM when an interrupt is deactivated. */
>> +		kvm->arch.vgic.no_irqfd_resample = true;
>>   	}
> 
> [Severity: Low]
> Is this plain store to no_irqfd_resample, together with the plain store
> dist->initialized = true in vgic_init(), properly ordered for lockless
> KVM_IRQFD callers?
> 
> synchronize_srcu_expedited(&kvm->irq_srcu) during VGIC initialization does
> not order kvm_irqfd_assign() because the irqfd path does not enter irq_srcu
> until after kvm_arch_intc_initialized() and kvm_arch_irqfd_allowed().  As a
> result, a concurrent KVM_IRQFD(KVM_IRQFD_FLAG_RESAMPLE) call can observe
> initialized == true with a stale no_irqfd_resample == false on arm64,
> allowing a resampling irqfd to attach to a VGICv5 VM, and the unmarked
> accesses also trigger KCSAN data races.
> 
> Publishing dist->initialized with smp_store_release() (similar to
> dist->ready) paired with smp_load_acquire() on readers, and using
> WRITE_ONCE()/READ_ONCE() on no_irqfd_resample, would ensure ordering.
> 
Again, this isn't really needed IMO.

Thanks,
Sascha

