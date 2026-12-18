Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605447;
	b=LerMGuqarDqrwIRcgsTDarP77oplwqyKC4OalfW4BGekTF+OCgZFzZIPbGe3TMh56nb5
	 ewg0uS67tp9uBTNUwaHdHHzf4izwdhCq6S/V/ONMgHraxfaCJpdPRbbDIMn5EC5xD5tth
	 pKmfhMlKAhT7z9hrQHnVbJMOSUIPrYu8uSKA/oPyr63/qGZsW6ZfnSEVlVKdjNfHcyKHX
	 8zvS8c/STV44cOf2HShV2B1sIHYwIe9EpdjEXy1pIJFkZa53Gf5F5Q7tSvst4WI7PjHG/
	 RAvnKabOkb4opy3c5jTBE9LAdEC/S1sdBEU7949iIZQzlN4TX1dJ5JPWa8/ZI58fQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605447;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6m3Q/hK/V5oBlu8w+5EYL5QjDMiDxZhRsBSAWrP56d8=;
	b=jmnnGOG/VHW/dSvPRe8qr4X8eg0O8uQVctw6n0CZv8Z2GTpkqrbY9Gi3AEGT5bPLicMz
	 WAImEM8zrTe2BzZWgkSL9A27bjVc2zhXRI20nNXjkwScPZgSpDPAXFFek/GYurMIu3gMi
	 IPm0upHNgkNT/8WVdaPHBkuDs2BICHV06A2QCP1HyC+KIh4tmmQcIwf6rihaEPuE9SBPf
	 ms1B17tTfccmHgVNRcA/Pcao8LTypFU0o9szWIPqF4n+r/tLr3VupcvnVrZCbunATBwH6
	 ljaHRj982UpN33BwDERWAeVIMEHtuy+bqdE7BHs7RVk9BrnahjHTTmYDK3gKmQYefgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rIZAZ16g;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F5DC606A32D;
	Fri, 18 Dec 2026 14:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rIZAZ16g
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0C9D21476;
	Fri, 18 Dec 2026 06:50:43 -0800 (PST)
Received: from [10.0.136.87] (M0PRX50XMG.cambridge.arm.com [10.0.136.87])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E6D2B3F628;
	Fri, 18 Dec 2026 06:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797605445; bh=qa5nPqu3z+dinYfskLZ1m1/90pgX+sX09UjYrYM8eB8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rIZAZ16gB15UUuaF+6CNkUux/1ine/Etj9S2ekB0lyNXV3ym7Jx4EJ/f5pYE8fr2d
	 wvLT0mgRm5bCE6DPJuO0lHmhtrkXhvnoG96ey9lch3Ly5Ahsjif08dzvhcEkIUXF0A
	 KRwq9AycbNR4td/5pTzua7rc0KF1ZJXEF0oeBfPk=
Message-ID: <12b41606-5ca2-4c15-a3e2-2633a547448a@arm.com>
Date: Fri, 18 Dec 2026 14:50:43 +0000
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
Subject: Re: [PATCH 09/10] KVM: arm64: vgic-v5: Report irqfd resampling as
 unsupported
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
 <20261217-kvm-vgicv5-fixes-v1-9-4e187e919e8f@arm.com>
 <sashiko-outbox-275166@kernel.org>
Content-Language: en-GB
From: Sascha Bischoff <sascha.bischoff@arm.com>
In-Reply-To: <sashiko-outbox-275166@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 11:52, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] KVM: arm64: KVM_IRQFD still allows KVM_IRQFD_FLAG_RESAMPLE on
>    VGICv5 VMs
> - [Medium] KVM: arm64: KVM_CAP_IRQFD_RESAMPLE advertised on GICv5-only
>    and no-VGIC hosts
> - [Low] KVM: arm64: data race on no_irqfd_resample in
>    kvm_vm_ioctl_check_extension()
> --
> 
> commit d36217b4fefaa911db8d7b06c9412f9bbce8936f
> Author: Sascha Bischoff <sascha.bischoff@arm.com>
> 
> KVM: arm64: vgic-v5: Report irqfd resampling as unsupported
> 
> This commit adds a no_irqfd_resample flag to struct vgic_dist, sets it
> during VGICv5 creation, and uses it to report KVM_CAP_IRQFD_RESAMPLE as
> unsupported on VGICv5 VMs.
> 
>> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
>> index 6db64bf201feb..5aee0280561a1 100644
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
> Should arm64 also override kvm_arch_irqfd_allowed() to reject
> KVM_IRQFD_FLAG_RESAMPLE when kvm->arch.vgic.no_irqfd_resample is set?
> 
> Without an arm64 override, kvm_irqfd_assign() falls back to the weak
> default in virt/kvm/eventfd.c and still accepts KVM_IRQFD_FLAG_RESAMPLE on
> a VGICv5 VM when userspace probes KVM_IRQFD directly.
> 
> Because VGICv5 never calls kvm_notify_acked_irq(), a level-triggered SPI
> asserted through that irqfd stays permanently asserted and resamplefd is
> never signaled.

Yes, kvm_arch_irqfd_allowed() should be overridden to reject any 
attempts to use resamplefd. I've added an override for it.

> 
> [Severity: Medium]
> Can this still advertise KVM_CAP_IRQFD_RESAMPLE on a GICv5-only host or a
> host without an in-kernel VGIC?
> 
> When userspace queries /dev/kvm (kvm == NULL) or queries a VM fd before
> KVM_CREATE_DEVICE, this returns 1 even if vgic_present is false or
> vgic_v5_probe() only registered KVM_DEV_TYPE_ARM_VGIC_V5 because
> ARM64_HAS_GICV5_LEGACY is absent.
> 
> Userspace then assumes irqfd resampling is available even though no VM on
> the host can support it.  Gating this on vgic_present &&
> (kvm_vgic_global_state.type == VGIC_V2 || vgic_host_has_gicv3()) in
> addition to the per-VM check would report 0 on those hosts.

No, that's overcomplicated and not needed. The existing behaviour is 
that we always report it as being supported. Now, once GICv5 is created 
we mark it as unsupported. There's no need to overcomplicate this - it 
is supported by the arm64 KVM implementation in general, but not with GICv5.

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
> Is there a data race between this plain write to
> kvm->arch.vgic.no_irqfd_resample and the lockless read in
> kvm_vm_ioctl_check_extension()?
> 
> CPU0                                 CPU1
> KVM_CREATE_DEVICE                    KVM_CHECK_EXTENSION
>    ...                                  kvm_vm_ioctl_check_extension()
>    kvm_vgic_create()
>      no_irqfd_resample = true             !kvm->arch.vgic.no_irqfd_resample
>                                             <-- data race (no locks held)
> 
> kvm_vgic_create() runs under kvm->lock and kvm->arch.config_lock, while
> kvm_vm_ioctl() dispatches KVM_CHECK_EXTENSION with no locks held, so
> concurrent calls on the same VM fd trigger a KCSAN data race.
> 
> Pairing WRITE_ONCE() here with READ_ONCE() in
> kvm_vm_ioctl_check_extension() eliminates the race.
> 
This really isn't needed unless userspace is actively trying to break 
things for itself. It gains us nothing real by doing this.

Thanks,
Sascha
