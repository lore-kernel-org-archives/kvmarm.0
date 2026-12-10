Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915596;
	b=09MnFE98o+zflkAcCAcYd9AVj1QiQdkz2W2NgayOxR/4GYtJyguwhigtnnRS0bQ+l5D0
	 XlHv5vjYz9hLomiyl/mOHt1vOIgk5ielRNfO4c273gjvxal42M4Uv3YJJw1b9A7WMhRfL
	 2RqujNnV1+4cyHPnrQTIpoPteTyD7tJ991pXPAr6wGVMND81p0UT+YdZNMZcLBUnpHJH+
	 GyCJh3lQtjGaL8OGZiovT6m06DlfzE/ZfvEq9UGvEnv+LhpzkW0PTRuHs9g2DN8zyDBoI
	 Jhi2VGQo7sdcSr4NAv1P7yA1ob0ulsxqG83ZREyFlIYLY2gnIeGtBfLeIvVb5ZXZUkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915596;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bagQfwMPi1PBU+BZNql6W0vHuMZRiq6zhsxQHUdxC/s=;
	b=I6+0uUo7PgtuSXd+1nGrr96BcaZY0+WyvavUWWgxeYe/ZU0UzcCPs7BB1xUvvaPV/mTD
	 ubGbqbPjm7bX2Ti5i7dJGh5+e4Iqm3b+cxEa4A45kvF/dcMpKmiT2av3n77AOfQTTkYYI
	 XBEUinhbmQAVrrpw4ddw15wlIKU18w5mJHKZ4/uMT9OOfrBniZPPRVESOvTFwSzZvpCyh
	 iWHXtvIOKVRr/ytqIPVjUu1yR+Jx3XxGhiKy8RaLDeN1QC5pMC+QxUSdux1nrIw1Rj9KM
	 MOin5gU0lVjEugicI9i1Ee7MkPUGVmFpL1ae+TksF5nNZa0g6PpLL/kgVXjzrN8ITWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7rpakW8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE38606A31A;
	Thu, 10 Dec 2026 15:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7rpakW8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBAA1F0092B;
	Thu, 10 Dec 2026 15:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915596;
	bh=bagQfwMPi1PBU+BZNql6W0vHuMZRiq6zhsxQHUdxC/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k7rpakW8OKFLBKdp4RkKTFB0luSWL82CN6te/iuhAChAmCMfvLMNzJepIKszea6a7
	 tXKtUwgxGDb+9CZystPeun6o1VEvbpd0eDywOPLUw6dtI2qAuonss9XJNdLIC8e4oY
	 Z2+QvB0XtEJF2944Rmks6BIqSjh6p6oplG851wfnJ0ZaTUUrhTLGREHaAeGuwgCe7W
	 Xk3/XDtndgIzNMKhsbrV0SF5mV14d3hbSLJDZ+8i+7x/Gq2CoNIVEZdUfYsbPLKt7a
	 ztKl47VGmRIUO6CF7EIJsQ4M/aKyfY00A/FlufwqsjfdVnTbWx/kZoyl3DTzXadGbs
	 qOrCaMAZboXOw==
Message-ID: <sashiko-outbox-261413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] arm64: kvm: save and restore ACCDATA_EL1 if used
 by host
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnd Bergmann" <arnd@kernel.org>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210145406.2786343-2-arnd@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-2-arnd@kernel.org>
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
Date: Thu, 10 Dec 2026 15:13:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] KVM: arm64: ctxt_has_accdata() races with ID_AA64ISAR1_EL1
  updates on VHE
- [Low] KVM: arm64: skipping host ACCDATA_EL1 switch assumes FGT and HCX
  are present
--

commit eb7aae61903d499a01e1d232f85b42118347ac54
Author: Arnd Bergmann <arnd@arndb.de>

arm64: kvm: save and restore ACCDATA_EL1 if used by host

This commit updates ctxt_has_accdata() so that host ACCDATA_EL1 state is
also saved and restored when CONFIG_ARM64_LS64_ACCDATA is enabled and the
guest exposes LS64_ACCDATA.

> diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/=
hyp/include/hyp/sysreg-sr.h
> index a8689144c8e65..337951b207564 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> @@ -157,8 +157,13 @@ static inline bool ctxt_has_accdata(struct kvm_cpu_c=
ontext *ctxt)
>  {
>  	struct kvm_vcpu *vcpu;
> =20
> -	/* The host never uses ACCDATA_EL1 */
> -	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) || !ctxt_is_guest(ctxt=
))
> +	/* The hardware does not support ACCDATA_EL1 */
> +	if (!cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA))
> +		return false;
> +
> +	/* Host context is unused without CONFIG_ARM64_LS64_ACCDATA */
> +	if (!IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) &&
> +	    !ctxt_is_guest(ctxt))
>  		return false;
> =20
>  	vcpu =3D ctxt_to_vcpu(ctxt);

[Severity: High]
Can ctxt_has_accdata() race with concurrent ID_AA64ISAR1_EL1 updates on VHE
and corrupt host ACCDATA_EL1?

On VHE, __vcpu_load_switch_sysregs() and __vcpu_put_switch_sysregs() evalua=
te
ctxt_has_accdata(host_ctxt) without holding kvm->arch.config_lock.  Before
the first KVM_RUN finalizes ID registers, userspace can run vcpu_load() and
vcpu_put() on one vCPU via KVM_PRE_FAULT_MEMORY while another thread toggles
ID_AA64ISAR1_EL1.LS64 on a second vCPU via KVM_SET_ONE_REG:

CPU0                                CPU1
KVM_PRE_FAULT_MEMORY (vcpu0)
  vcpu_load(vcpu0)
    __vcpu_load_switch_sysregs()
      save host ACCDATA_EL1
      load vcpu0 ACCDATA_EL1 =3D X
  cond_resched()
                                    KVM_SET_ONE_REG (vcpu1)
                                      set_id_reg(ID_AA64ISAR1_EL1)
                                        clear LS64 to 0
  vcpu_put(vcpu0)
    __vcpu_put_switch_sysregs()
      ctxt_has_accdata() =3D=3D false
      skip host ACCDATA_EL1 restore <-- host returns with ACCDATA_EL1 =3D X

Because userspace controls vcpu0's ACCDATA_EL1 via KVM_SET_ONE_REG, the host
thread returns to EL0 with an attacker-chosen ACCDATA_EL1, allowing a forged
PASID to be submitted with ST64BV0.  In the reverse transition (0 to
LS64_ACCDATA), vcpu_load() skips saving host ACCDATA_EL1 and vcpu_put()
restores a stale value from per-CPU host_ctxt, leaking or reusing another
task's PASID.

Gating host ACCDATA_EL1 save and restore only on
cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) and
IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) would keep load and put symmetric.

[Severity: Low]
Can an arm64 CPU implement FEAT_LS64_ACCDATA without implementing FEAT_FGT
or FEAT_HCX?  This question rests on an architecture detail that could not
be confirmed from the kernel source.

In the kernel, ARM64_HAS_LS64_ACCDATA, ARM64_HAS_FGT, and ARM64_HAS_HCX are
detected independently, and kvm_vcpu_load_fgt(), __activate_traps_hfgxtr(),
and __activate_traps_common() skip programming HFGRTR_EL2/HFGWTR_EL2 and
HCRX_EL2 when FGT or HCX is absent.  If a CPU can provide FEAT_LS64_ACCDATA
without FGT or HCX, skipping host ACCDATA_EL1 switching when LS64_ACCDATA is
hidden from the guest would leave the host's live ACCDATA_EL1 accessible to
the guest without trapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210145406.2786=
343-2-arnd@kernel.org?part=3D1
