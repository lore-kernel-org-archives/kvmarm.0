Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014999;
	b=GxqFB9QLR2vj7vgFwC33wg0fb+qAqxKB2gCYrjWGOzUqV4XNF8Sf0arPQNxkJMZJGsGQ
	 hWar/E2h6qOY+8mqd0oo4cb5H0gTkdGYdJUzivdzcPY0xyyOv51P9iAdRgGBcEC2AaJiC
	 +J7snqmN/GAD69qcvD8rI4sZGCGEFE7uxTHBJzoFXa6f3TcZT3z0BUxdGqXIEWb3J7UIA
	 lF4ses/7myv9P4KxQVAMd+Mnc2jQRmRft91caXyDrVUY8IzRSPzR+OFrmCeSZDHju/KGP
	 KMewCP0A7DH/B6zSg+eagRV1FVDX8h5MhNR1LrGyE11zR4qWNEH3KIh7nC0nG0+kxIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5fhST+2hFq5TuA6hz6JPmfliPCi4ISNB9GTcxORV3UU=;
	b=H+K//XDr1+yzritQ3XBJ4VIIiY8VIJqlYhM9REtyxWqZ/xzwPN7mVLcMtwWbyobOkCJC
	 J0NZSxavoBnH7aGvad35W92XfGFmrtpaOola4HnVY1BliRGvjq3uFYaNn3fD9+VOKZC8s
	 JmhjSWkl2j4POSOfwmfp+R6/DNart4A04N5iuXAclxZLAKDCc1EyiCCKWdfD31PVxvtAa
	 TdZeUUSmZ/Tpv3unuTawTt/HdnHK4EmYosNIAwdkLWXM5+OXh9La/letjERfoY859g454
	 le5S/IAK2cc29ICw2PTfZLEc56PA1/Ov12RZxf7OIj/sUTXNbpwq0Mhr3iMwERHJilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exhHX53m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52285606A325;
	Fri, 11 Dec 2026 18:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exhHX53m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B39971F01563;
	Fri, 11 Dec 2026 18:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014999;
	bh=5fhST+2hFq5TuA6hz6JPmfliPCi4ISNB9GTcxORV3UU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=exhHX53m19rv45GoJaIaTaA1BGHEbow2fR0cZHQyEZFOw5uEb3dChlE/yWvwOO+fe
	 nemRFBbK/gfBWHsyozdrURO6eMFnSdIEuK420b2UDt5e175kDHj/h5svjbabzr/lUz
	 caiigSw/cZGf+JQmcu6so6eBmJjm/Vv2t05STWMDNZg69MgLIKXagwMRaCfsglwiEM
	 ek4U408550fjEMh69TKm6U/tNJCX16JzonRfBJfFFT61gG9proKrmRswoiApCk8JPm
	 pQSp74KnN7d8BNBeEi9dW80gEz0QpcHVMTFRvuyxx87o4lORXen/kToUV6eOBbiM8y
	 YAc6/lqH8opAQ==
Message-ID: <sashiko-outbox-264331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/31] KVM: arm64: Set up FGT for Partitioned PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Colton Lewis" <coltonlewis@google.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-perf-users@vger.kernel.org, "Oliver
 Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261211182238.2460233-13-coltonlewis@google.com>
References: <20261211182238.2460233-1-coltonlewis@google.com>
 <20261211182238.2460233-13-coltonlewis@google.com>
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
Date: Fri, 11 Dec 2026 18:49:58 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] KVM: arm64: untrapped PMCR_EL0 writes bypass PMUVer LP
  sanitization
- [Low] KVM: arm64: confirm MDCR_EL2.HPMN isolation for untrapped
  PMSWINC_EL0/PMCR_EL0
- [Low] KVM: arm64: confirm FGT trapping of PMXEVTYPER_EL0 and AArch32
  CP15 PMU
- [Low] KVM: arm64: confirm PMICNTR_EL0 isolation with untrapped
  PMCNTEN/PMINTEN
- [Low] KVM: arm64: __compute_hdfgwtr2() uses HDFGRTR2_EL2 instead of
  HDFGWTR2_EL2 bits
--

commit 2d3cc6d33f41a190ef2b451e1a081f260528d29f
Author: Colton Lewis <coltonlewis@google.com>

KVM: arm64: Set up FGT for Partitioned PMU

This commit configures fine-grained trap registers (HDFGRTR_EL2,
HDFGWTR_EL2, HDFGRTR2_EL2, and HDFGWTR2_EL2) for partitioned PMU guests
to trap a subset of PMU registers while leaving common counter and
control registers untrapped.

> diff --git a/arch/arm64/kvm/config.c b/arch/arm64/kvm/config.c
> index 6f668148ccc11..53b753e81de85 100644
> --- a/arch/arm64/kvm/config.c
> +++ b/arch/arm64/kvm/config.c
> @@ -1893,12 +1893,64 @@ static void __compute_hfgwtr(struct kvm_vcpu *vcp=
u)
>  		*vcpu_fgt(vcpu, HFGWTR_EL2) |=3D HFGWTR_EL2_TCR_EL1;
>  }
> =20
> +static void __compute_hdfgrtr(struct kvm_vcpu *vcpu)
> +{
> +	__compute_fgt(vcpu, HDFGRTR_EL2);
> +
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		u64 set =3D HDFGRTR_EL2_PMOVS |
> +			  HDFGRTR_EL2_PMCCFILTR_EL0 |
> +			  HDFGRTR_EL2_PMEVTYPERn_EL0 |
> +			  HDFGRTR_EL2_PMCEIDn_EL0 |
> +			  HDFGRTR_EL2_PMMIR_EL1;

[Severity: Low]
This question rests on an ARM64 architecture detail that could not be
confirmed from the kernel source: with FEAT_PMUv3_ICNTR and
MDCR_EL2.TPM =3D=3D 0, can guest accesses to bit 32 of PMCNTEN/PMINTEN or to
PMCR_EL0 observe or alter the host-owned PMICNTR_EL0 counter?

drivers/perf/arm_pmuv3.c allocates bit 32 (ARMV8_PMU_INSTR_IDX) for host
perf events, while kvm_vcpu_pmu_guest_counter_mask() keeps it out of the
guest partition.  Since PMCNTEN, PMINTEN, and PMCR_EL0 stay untrapped, a
yes answer lets a guest observe or toggle host PMICNTR_EL0 and its IRQs.

[ ... ]

>  static void __compute_hdfgwtr(struct kvm_vcpu *vcpu)
>  {
>  	__compute_fgt(vcpu, HDFGWTR_EL2);
> =20
>  	if (is_hyp_ctxt(vcpu))
>  		*vcpu_fgt(vcpu, HDFGWTR_EL2) |=3D HDFGWTR_EL2_MDSCR_EL1;
> +
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		u64 set =3D HDFGWTR_EL2_PMOVS |
> +			  HDFGWTR_EL2_PMCCFILTR_EL0 |
> +			  HDFGWTR_EL2_PMEVTYPERn_EL0;

[Severity: Medium]
Can untrapped guest writes to PMCR_EL0 set PMCR_EL0.LP when the guest is
configured with ID_AA64DFR0_EL1.PMUVer < V3P5 on a FEAT_PMUv3p5 host?

Userspace can lower guest PMUVer below V3P5 (or the host can cap it under
ARM64_WORKAROUND_PMUV3_IMPDEF_TRAPS), where PMCR_EL0.LP must be RES0 as
enforced by kvm_pmu_handle_pmcr().  Leaving HDFGWTR_EL2_PMCR_EL0 clear
lets a guest set LP directly in hardware until context switch masks it.

Trapping HDFGWTR_EL2_PMCR_EL0 when !kvm_has_feat(vcpu->kvm,
ID_AA64DFR0_EL1, PMUVer, V3P5) on a FEAT_PMUv3p5 host would preserve the
sanitization.

[Severity: Low]
This question rests on an ARM64 architecture detail that could not be
confirmed from the kernel source: with MDCR_EL2.TPM =3D=3D 0 and
MDCR_EL2.TPMCR =3D=3D 0, can guest writes to PMSWINC_EL0 bits >=3D HPMN or =
to
PMCR_EL0.{P,X,DP} affect host-owned counters HPMN..N-1 or trace export?

__compute_hdfgwtr() leaves both HDFGWTR_EL2_PMSWINC_EL0 (not listed in
the commit message) and HDFGWTR_EL2_PMCR_EL0 clear.  If the answer is
yes, a partitioned PMU guest can increment or reset host-owned counters
or alter host external trace export.

[Severity: Low]
This question rests on an ARM64 architecture detail that could not be
confirmed from the kernel source: with MDCR_EL2.TPM =3D=3D 0, can a guest
bypass HDFGRTR_EL2 and HDFGWTR_EL2 traps via PMXEVTYPER_EL0 (with
PMSELR_EL0 untrapped) or via AArch32 EL0 CP15 PMU accesses?

If the answer to either is yes, a partitioned PMU guest can bypass event
filtering (such as disallowing EL2 counting), read host PMCEIDn or PMMIR
values, or modify PMOVS without trapping to KVM.

[ ... ]

> +static void __compute_hdfgwtr2(struct kvm_vcpu *vcpu)
> +{
> +	__compute_fgt(vcpu, HDFGWTR2_EL2);
> +
> +	if (kvm_pmu_is_partitioned(vcpu->kvm)) {
> +		*vcpu_fgt(vcpu, HDFGWTR2_EL2) &=3D
> +			~(HDFGRTR2_EL2_nPMICFILTR_EL0 |
> +			  HDFGRTR2_EL2_nPMICNTR_EL0);
> +	}
>  }

[Severity: Low]
Should this use HDFGWTR2_EL2_nPMICFILTR_EL0 and HDFGWTR2_EL2_nPMICNTR_EL0
instead of the HDFGRTR2_EL2_* read-trap macros?  The bit positions happen
to match today in arch/arm64/tools/sysreg, so there is no runtime bug,
but the register prefix is mismatched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211182238.2460=
233-1-coltonlewis@google.com?part=3D12
