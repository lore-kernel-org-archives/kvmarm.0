Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432855;
	b=HM/R2Z6zwyfdV+/TIEhEuFzkqN2TIaUgbfM0qXb0Ym+xA2hh5+EBeWSc0FocYP8KagGD
	 klijpFCiGH+VSmSwWzngw/N7yCNpFtPBSBX6AmBW8j8X4Kyk79QOPOkj2OYeKTA8wpS/p
	 yj5WMkmYAPVAdmFgoNKz7ygFOkWs3mrer+7FpHyNKy3FNc69xshwo+HNX6AxWw+tQ+Laj
	 ngTNwQHZWWqJsAGCp+2gMYuDtBplc8gcv7HEEM87jJBRnF1x0vrBfZ1fmf6pRymOuW+tN
	 8RGsJ0w/Oni5R9gqYIFt/0SHIPZFJkOooKxzAfnqd4CeQZFZdnrZTsl1X56+MkBmHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
	b=v+mdODrelGuhpL0bDYemeSRjeaFY8fyqcOjpUhypmzWGp5ku7XC6f0011I4EYMdkPCiH
	 IPr00TwhO5ZA7RNC7CbuanjzgC/iBAal1qg0TVVRIuWc7xsbqe9yS4zti4K+6bAfyo4Ri
	 MPPChs5CsioOw4CvymPThqRjIc+4BSkipRH5Llzdjz2w/D/hUgwrwk1Klfe/L2Y28Aln9
	 Dh5BjKX0g7b6Y68IbBjnaPkAfT8OK1TDCys5oOO6kdWYfr6DFmJ1/o/pSiZdY2/u69MbT
	 HNh0yoeSzbWDKmBH463g8u9Ls0AKGWJhnnlLn7hTKJ2UbWq+b79KCcUz31n98RiHung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="J7KJ4/Kp";
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A70F606A33F
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 14:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A70F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=J7KJ4/Kp
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f2f2edb19so193777585a.0
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 06:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797432853; x=1798037653; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
        b=J7KJ4/KpjEkPvFjz7XIbqqYOfPlFhFyrWUO45duY+QOvh9YeHFe+iQaKyCUrfwSk87
         /hOEpvjF5ZRkkx7SJMNfWP2XSOUgMKYiKM5ky5QO50pawzEOQ/NxKXIEst3qe3K4gJHk
         j6kW3MT/GByeAb6IuvMaWEI6LZWyi2fvJ2aWSlJFt8pFPjVshuyB8VrCThyIlxEXfVQ2
         ZDriotMQDgG83vouqBDMt7a84MQ9JaiuBkO5dj7pRe+DmC4ggUVI4WcJmTM8Zfqc7Nqd
         hx3Ba3Jatds98Xy3S0VK1cYJDKxhfPL7BZUTofXXonBAyzSco+GPjEwIlGShtbGnshTu
         UAHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432853; x=1798037653;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qu6XGTnS/+67qN2vvSCQJ0/i7GV5MfhecUpwVb/xhd4=;
        b=JXkltDkYamSxIW6ZHTyCdb4D4kYwpsL4I9/3YaPiRfu9DeR0By1Nh1wkq4+nATwzMA
         15TzfCvHOdhemaMqIO2alTUQjM1BCpnYqigSf5ECRqLm+lRc7eCQVd7d95KWCsoPwt93
         BDg6vUIptl6d6tn//AkXyRS/Su1cRnID0T5VGYJicgfc8JvR3E1wmYpyVtP+31dWWAE8
         09sEtvqx9pNMQaojgBrnQo3Kjhtb+3DNtkw6cibcGX9r4SXG84Y9/4thvevY02UN/CXx
         r/hLTF3xWUszgqyYwi/AFSfRhIIwbjnad3tq4E/cO+ijwubynXaqHkhQwCtdPG9m5fCB
         +HlA==
X-Forwarded-Encrypted: i=1; AL+hErG42wtkHlFl5OFmZSHege/f2VYOQ8Vnp55qT0Yw9Ecbl1xWVYjKI9rv/ss9eqnEAh8v2aCXEds=@lists.linux.dev
X-Gm-Message-State: AB4q+uE5GpHpb/ykzgF3KyszogotAnTLPlxtUq7TT7jbtn5jnhmbnc+1
	aV1ltwiaYwoxPBOIW3rYiSmlFt6jvhRklV2OB8jY+smRzzry3djIXd/cJTlB2qYSl4Q=
X-Gm-Gg: AZFdTZf53L/MCmJ5MNUjnGt5miyzcrViBilVSf93IuishDTeu3ZyERP879lMmvhmxss
	9eja65nKWyhHqMh4yV5Pdgx3Nx3f+Ky3xTpMFV5KcNnuo6xQKNwFwftb7xkE8+vaakc7UtumxNU
	GjPtgTjl+tG8FlyOqyet/l4K5qrd5H/v+d5d5vRZsjBu0mIdXfwhg1Z9dShgis4LkFPEkbpi2qo
	c4LeAY3wThM32lMXCvbvag2Twqnftt5Istvs6JrJmR/cb8/cr+sXHH+a8U0XQhShmC3M2VrWFDm
	De0akpLMWaR+UBB+1tSrEdnL0okRWFjJxSFH4iT/kXC92Gn7hhWQ/65AZ2HhOjk6o8ZG1yftWSN
	8SnHbekZ8XKooEC0vjAlZHU1U0C3yBhGySpF1awhyecUEzqSCk3LnrrSCEgH9zeAhXzgQtdrWFj
	MTmVUk3hgh0XGVqzQtbKzuU5ZaJW0JGWz0HKMPPNRAHXjQwRWNvwDr1BpQFY1PnJC19fLXBpv0R
	twHhsya+cJBN95yOBRsVRnVUIHxuyYnNG5D912sQBbhasNfLVXZqw/827EH5n0trd07gaoOhlAA
	wgy5RovWPyoeTtZl0MX2p+zccChYbEWRAQ2E5Xn8og==
X-Received: by 2002:a05:620a:6696:b0:949:7502:69c with SMTP id af79cd13be357-94d49b0ea49mr349058785a.73.1797432853167;
        Wed, 16 Dec 2026 06:54:13 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm146632485a.39.2026.12.16.06.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:54:12 -0800 (PST)
Date: Wed, 16 Dec 2026 17:54:08 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v3] KVM: arm64: Only emulate an SError's entry for vCPUs
 with NV
Message-ID: <ayKmECqbs-TNEc2M@stanley.mountain>
References: <20261007080833.371899-1-fuad.tabba@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261007080833.371899-1-fuad.tabba@linux.dev>

On Wed, Oct 07, 2026 at 09:08:33AM +0100, Fuad Tabba wrote:
> kvm_inject_serror_esr() emulates an SError's exception entry when the
> host's copy of PSTATE says SErrors are unmasked, although only NV needs
> this, for a nested context whose guest hypervisor owns the vSError. A
> protected vCPU's PSTATE lives at EL2, and the VMM can unmask SErrors in
> the host's copy before the first run, so KVM emulates the entry on that
> copy and the guest never takes the SError.
> 
> Emulate the entry only for a vCPU with NV, which protected VMs don't
> support, and otherwise pend the SError through HCR_EL2.VSE, as KVM did
> before commit ce66109cec867 ("KVM: arm64: nv: Take "masked" aborts to
> EL2 when HCRX_EL2.TMEA is set").
> 
> Fixes: 872383bd12e11 ("KVM: arm64: Add per-EC entry/exit state marshalling for protected guests")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20261001142109.794CA1F000FF@smtp.kernel.org/
> Suggested-by: Oliver Upton <oupton@kernel.org>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
> v3:
>  - Gate the emulated entry in kvm_inject_serror_esr() on vcpu_has_nv(),
>    instead of masking SErrors in the host copy at first run (Oliver).
> 
> v2:
>  - Set PSTATE.A and clear SCTLR2_EL1.NMEA in the host copy when the hyp
>    vCPU is created, instead of testing vcpu_is_protected() in
>    kvm_inject_serror_esr() (Marc).
> 
> Applies on kvmarm/next. A follow-up to "KVM: arm64: Confine protected VM
> vCPU state to EL2" [1], from Sashiko's review of its v4 patch 12.
> 
> v2: https://lore.kernel.org/r/20261006092826.2201763-1-fuad.tabba@linux.dev/
> v1: https://lore.kernel.org/r/20261005050352.836980-1-fuad.tabba@linux.dev/
> [1] https://lore.kernel.org/all/20261001135711.1640520-1-fuad.tabba@linux.dev/
> 
>  arch/arm64/kvm/inject_fault.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
> index d6c4fc16f8795..96bf926ca520e 100644
> --- a/arch/arm64/kvm/inject_fault.c
> +++ b/arch/arm64/kvm/inject_fault.c
> @@ -371,15 +371,15 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
>  	}
>  
>  	/*
> -	 * Emulate the exception entry if SErrors are unmasked. This is useful if
> -	 * the vCPU is in a nested context w/ vSErrors enabled then we've already
> -	 * delegated he hardware vSError context (i.e. HCR_EL2.VSE, VSESR_EL2,
> -	 * VDISR_EL2) to the guest hypervisor.
> +	 * With NV, emulate the exception entry if SErrors are unmasked: in a
> +	 * nested context with vSErrors enabled, the hardware vSError context
> +	 * (i.e. HCR_EL2.VSE, VSESR_EL2, VDISR_EL2) is delegated to the guest
> +	 * hypervisor. Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
>  	 *
>  	 * As we're emulating the SError injection we need to explicitly populate
>  	 * ESR_ELx.EC because hardware will not do it on our behalf.
>  	 */
> -	if (!serror_is_masked(vcpu)) {
> +	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
>  		pend_serror_exception(vcpu);
>  		esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
>  		vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));

This change got flagged...

  For a VM without nested virtualization, with PSTATE.A set and
  SCTLR2_EL1.NMEA set, serror_is_masked() is false. That used to
  emulate the SError's entry; since 3bd107ed6b23 ("KVM: arm64: Only
  emulate an SError's entry for vCPUs with NV") it goes through
  HCR_EL2.VSE, and a virtual SError is masked by PSTATE.A alone.
  So the guest doesn't take a non-maskable SError until it clears A.

  Note: I can't test this on QEMU because it doesn't support
  FEAT_DoubleFault2.

  Proposed fix below:

regards,
dan carpenter

diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -373,13 +373,16 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 	/*
 	 * With NV, emulate the exception entry if SErrors are unmasked: in a
 	 * nested context with vSErrors enabled, the hardware vSError context
 	 * (i.e. HCR_EL2.VSE, VSESR_EL2, VDISR_EL2) is delegated to the guest
-	 * hypervisor. Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
+	 * hypervisor.  Also emulate it when PSTATE.A is set and SCTLR2_EL1.NMEA
+	 * makes the SError non-maskable: a virtual SError is masked by PSTATE.A
+	 * alone.  Otherwise, HCR_EL2.VSE delivers it once it is unmasked.
 	 *
 	 * As we're emulating the SError injection we need to explicitly populate
 	 * ESR_ELx.EC because hardware will not do it on our behalf.
 	 */
-	if (vcpu_has_nv(vcpu) && !serror_is_masked(vcpu)) {
+	if (!serror_is_masked(vcpu) &&
+	    (vcpu_has_nv(vcpu) || (*vcpu_cpsr(vcpu) & PSR_A_BIT))) {
 		pend_serror_exception(vcpu);
 		esr |= FIELD_PREP(ESR_ELx_EC_MASK, ESR_ELx_EC_SERROR) | ESR_ELx_IL;
 		vcpu_write_sys_reg(vcpu, esr, exception_esr_elx(vcpu));
