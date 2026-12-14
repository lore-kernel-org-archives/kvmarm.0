Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236419;
	b=kmaAStRpNfNFhQ8jVwvX57TZNLZJ3JtZPsSRqoVPR5+QQOK3weSz9WH9XY9t3yGW3vaG
	 IPxXIuc4at/K7G1kCPHQbdkO1UIeWe2QhD2aGeentVUi87PNYcQDZClqkMPSmoinq6uqf
	 zO0DUyvASPWPHX+Uaa3UdA6aFfnQ48vtYeaTwnQ6RUT0LmgAYwi1516keoKImbAzAtR8H
	 raqO66qjhviYJfu+Pj3tb4uPhdzaNrvrcV3hRCWq1cz4+yjBRlPfaBjaCf6OnUGqBobMk
	 eZtuMkwvqxVjPyRX8bulmzGKSUOSgweld5uZgI2DPr+cLTrZ6+ZBIqFhu/z5ckfzOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
	b=zDJ7ZmJW3CVx+GwKGVr3Tpwb3pAcVPTR06lW1SwWIqaW2miaA3duU5kl7SHrrFDw7P+b
	 V+knopwJuXyLtp/za6gCIdDgSJv/VYfv8NSa9mhmuU4aRUBrc4JxQonv0eFh8VgMS5UnQ
	 /wwUqoipNoLaxJr9gUNj5FL/ztYD6BJ78c+042Wx/2hNmXW91rAMODT0jE0skMqL16NHe
	 8izhHmoQmQN14uRpr5PpNAtEEo4dk5mG4j/K5xlhL6re9C7IcHxQXU5AOWCfNsqD785gi
	 SjHbzPRm19y+lndUdDlGV/ROW0ikTOmRX/4dpQqQI0RDvqtU/4ndpLyD3tuEtEvibLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="J/jEH9Cb";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB2C606A31D
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 08:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=J/jEH9Cb
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so4071235e9.2
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 00:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797236416; x=1797841216; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=J/jEH9Cb4XYLqzWzmT5Cn9XbhNrGj6oDWSWR9c4cK066np7pPz4yd49lSLN/dvSBRs
         u2RaLq5j8YXK2v7eXca124SVS4qDAjYNuIxAefUngR0rKakTRY7BnPEqqy0D0PRTp+Se
         OqsJi/ou/wxCL2L9qkzAC/gz7OXAUq+E324ER6ArzOxMz5Tl6HqFIkmUEbfVlv2kD5gD
         cJFl6e1+jcMYYNsxj+5SdJJGwSnRscdP84sXb3KAUr5z1IQZBu4zk83nr8wDw+P3Wd8Z
         VF9qSX38CnI1vGlXa0SS+vT5PBERGACspXPMzAsOsQkT1K/t2yuQkVy++4k+qwed0gvH
         o7iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236416; x=1797841216;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Am81rvVjWIN+VmmQBAwJDld/ivE64vLDpyD6mtv8FW0=;
        b=upKQ5VK52oUOc2xNpdSJUQ3f6HJ2NDLwhakRid7/WJ2cWZPJvi53ROlUfFixqW6MDP
         AivOeHQw1TFm4/LNcqXIUu5Ihd4O4SyE3OeBqUdj7tIdCglsc9Oxe2D3DsvxoDi7ePuq
         55kYSCSAuBOJyVUodo60jCbE5Vm0tR1gR/2RWTsL0kKhU5H+WPcQvK5g+KPuSACeHSWR
         l81IsFH6nXGnAjwjkvq9qBZF94oBFgkGp7VQhhJzuADLmIhRKz+6/su1OyA7Yv5Bd48R
         GfbUlLg0CQ4MC7h+y0Pi9gJnNX80fGfughaMC6kxW306J+EtGQOfnmkLbuhJ4On+qhrK
         LaIA==
X-Forwarded-Encrypted: i=1; AL+hErHxhzhbGFEDte8MdvnwEtlTmBYcqtlmmiIs5KV8NYud5fulgYDAuuHae63+nptuv2MLNIrk2ls=@lists.linux.dev
X-Gm-Message-State: APuU4Z+OJyj5G20T23HkM8QezF0lc8CaiVRzZKSddBkn4uDViQNgifEo
	omui2a1OMSXWL4KR8dU+aQ9+UnLPGeGnGeh0Tez9uLWiL4N7pLkCuXTJR00ESmAWHHk=
X-Gm-Gg: AZFdTZcyX3OVZreWFM8MiZ1hmUqZzLEf9I3X9dWYN8uYtnJp0fGckc5I3uCXVsiQxCO
	JZGUZaoZc70TLU7AiruD7BUFdGxegRb7PrB4+phf2Fqrkem2juV7vr4tskSF/OtOOZdkc8Da0FL
	ln3cRf5EfFHCN+SmK6B+IA8oKklnslk6anqLp/j0Yg3crWkCLCDBMvcuCsGg1pmOfNRuyJCTwxc
	yYkuyuvOk/4er5uBOrXn74L/P9fSlsQXWkod24pOsH9N+unzuzFtPHn5GVPMFdIPknWkFwJW5o7
	RnyyzDlwo/WG5Xy7Hw7DmaAqnRU9gL4wuHb+0KYYunsLN5uiawB9W/6C5oobsyOOSbxwvH76iYY
	ZCvFwNzy+kLCN4awtWhRgDBKJy9ahrvtYpu7+Wti483mH0H2wZsdJmuBVWei3QbcnR7VJjh0DjZ
	amATKHJtABS0tZASGCQLG3oZ8E4JfzGyBBngyCclWi+jWbIhBTG/0pO6EvduK+M16gxCIGTrk3W
	RlpI7HJSgOXIjUEvBsxYReyCjzE8EwNQD6/0mh779O7cvWPujwPqkREpHxxUkE6P6vus5+3rxMw
	l6Rb6/aHBdCO/tVm4svi
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr69130935e9.24.1797236416275;
        Mon, 14 Dec 2026 00:20:16 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm340366405e9.8.2026.12.14.00.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:15 -0800 (PST)
Date: Mon, 14 Dec 2026 11:20:12 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Rusty Russell <rusty@rustcorp.com.au>,
	James Morse <james.morse@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Sebastian Ott <sebott@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>, Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when
 resetting a vcpu
Message-ID: <ax-mvMly54-SVYQ_@stanley.mountain>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
 <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
 <86ld62wre6.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <86ld62wre6.wl-maz@kernel.org>

On Sun, Dec 06, 2026 at 12:00:17PM +0000, Marc Zyngier wrote:
> On Fri, 04 Dec 2026 08:48:08 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
> > SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
> > commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
> > it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.
> > 
> > If we reboot a guest while there is a pending SError then KVM delivers
> > it to the freshly booted guest.
> > 
> > Clear HCR_EL2.VSE in kvm_reset_vcpu().
> > 
> > Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
> > Signed-off-by: Dan Carpenter <dan@pereq.eu>
> > ---
> > v4: no change
> > v3: no change
> > v2: new patch
> > ---
> >  arch/arm64/kvm/reset.c | 3 +++
> >  1 file changed, 3 insertions(+)
> > 
> > diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
> > index 26081d273408..4b1917b48edc 100644
> > --- a/arch/arm64/kvm/reset.c
> > +++ b/arch/arm64/kvm/reset.c
> > @@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
> >  	/* Reset system registers */
> >  	kvm_reset_sys_regs(vcpu);
> >  
> > +	/* Discard a pending SError */
> > +	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
> > +
> 
> It isn't obvious to me why that should be the case.  SError can be
> level-triggered (see R_KTWMT), and therefore keeps being asserted.
> I also don't see a requirement in the architecture for an SError to go
> away, even if it is edge-triggered (as it would when it comes to the
> memory subsystem).
> 

This patch is not based on testing, it's just that I was looking at what
should be cleared and took a maximalist approach.  The specs say this is
implementation defined in:
https://documentation-service.arm.com/static/6abbf41c6db85c5e6614c06a

R_KTWMT
  When any of the following apply, an SError exception behaves like an
  edge-triggered interrupt:

  • The SError exception is due to an External abort generated by the
    memory system that is taken asynchronously.
  • FEAT_DoubleFault is implemented.

  Otherwise, it is IMPLEMENTATION DEFINED whether the SError exception
  behaves like an edge-triggered interrupt or a level-sensitive interrupt.
  This might vary according to the source of the SError exception.

So we could implement it either way.  But I feel like clearing the SError
makes more sense, otherwise eventually we'll want to add a new way to
clear them between runs.  For example, there are ways that a guest could
trigger a crash on the next guest boot on the vcpu which could be
annoying.

[ AI wrote this paragraph ]  Or imagine we have flaky RAM.  A write from
the guest fails asynchronously while the guest has SErrors masked.  The
host takes the SError and KVM passes it on to the guest as a virtual
SError, but the flaky RAM took down the VM.  We reboot the VM but it has
to reboot again to clear the SError.

The only downside of clearing the SErrors is that if we have a device
which is continuously failing then maybe we'd want to keep that.  But
in that situation, hopefully, the device would trigger a new SError for
the new boot.

regards,
dan carpenter

