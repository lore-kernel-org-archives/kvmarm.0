Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999468;
	b=qX6Vt9n0kEQk+v1rolXYykRg3eo0mbJCjCQRVo6ZmI9UfRmJYBN3Mm/uUZkxx/7N1SJo
	 /+CA35aHTJHaGT1eLR0Rd9eoDO9aXxMBnZOQ1/WM+RWRa5EMq44BQeLGjr6QiQe3EquMz
	 erfYZHR5GMDEENgPcJNeHoEhkvKhs4Oqc2J5OaZyi7SZYw4pgUxSI0k/5byH0y/roRnKs
	 vHYPihfeYLcGq+gsAuTCR0OBcmSR1P6QlJLTrkFFXRKsRRgfHHVCxMelWCIVcTn2Bnp/Q
	 JwuWSCdHZ/mfDQzoiGghbzhfvienW9pas+n30s5uQi9V+JL41ybPa+aDW54Z48ZRYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999468;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zFe69Rg+sZX9tOmewDpQhZPBcPb5vAjGA5JrztaSS7o=;
	b=ArugWDhxbTZi49yrQ2s+56PCZsPGVKTxcrbrhuipqpyXU2cN/DsNhcJE9c3Adk4zxa0k
	 82oBjul7jraKzEEHzSasP/QtUsWftOMzJ03vSgiArdMv5tAorVCIQUMrDvPSpN68llmNZ
	 c2jCFE+VaF4wTHu3wx8GrDtlq6ihu0bI6NmcU1GAITmwahYpRUd/+dxIi9x/AoqaxRGl3
	 /qRLBctUs2a5PJIaKRBYnCgas5BEq7AhdW0UwZYHDTonx35fwbkMhUsABRtZF8IS2fQBo
	 mfbOLnqBlyH3ji+yz9X2avh7e75qbxd+6pFs8CnAsPg/LVbNfpXf2RmecN8gkL9XJDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1Vw4wqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC30606A31A;
	Wed, 23 Dec 2026 04:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1Vw4wqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DB61F000D9;
	Wed, 23 Dec 2026 04:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999468;
	bh=zFe69Rg+sZX9tOmewDpQhZPBcPb5vAjGA5JrztaSS7o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M1Vw4wqBecHC9rO4/3xg2gqtz5ITyKq7mipkk2F74nehZVA/WU9O1/DN/X5AkeBWM
	 c8fr3wNKSBGQ7DhJxl+PHeP9WnRmc4wSnxYTxAKSJ7DEtY3bQI2AceliO0AkjtOwyJ
	 ptGQZS26vIhKn/vaFZ5bUnAvQUErrEIbP+p4alz4SY/ELOzwIE8k4YLtN95MHp3SrB
	 +GQfvzv3d98JVmW3BcBiRMimnDV8ZIEj7HqH6NiPURohLoaZd6aR8/93DxAn3RxVvO
	 ZCFgswRaM+QWi2meYkcXqBTyVta+pTA47ifH6MCjaWUEbZynfPO5QTBRiDymYaN71s
	 jGTmCykNuw37g==
Message-ID: <sashiko-outbox-285466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 32/86] KVM: arm64: pvm: Filter guest ID registers
 and userspace writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-33-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-33-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:17:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] KVM: arm64: pvm_filter_id_reg() forces ID_AA64MMFR2_EL1.TTL=3D1
- [Medium] KVM: arm64: pvm_filter_id_reg() zeroes ID_AA64MMFR4_EL1
  leaving E2H0 as IMP
- [Low] KVM: arm64: pvm_filter_id_reg() leaves ID_AA64ISAR3_EL1.LSUI
  unfiltered
- [Low] KVM: arm64: duplicated pvm_filter_id_reg() check in set_id_reg()
--

commit df6ad0157c5f3a39828227c3aea381efe589b818
Author: Xiaodong Xie <xiexiaodong16@huawei.com>

KVM: arm64: pvm: Filter guest ID registers and userspace writes

This commit filters guest ID registers for PVM mode at VM initialization
and on guest reads, adds PVM access handlers for ID registers and
MPIDR_EL1, and restricts userspace ID register writes and writable masks.

> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index 6e20b9fbcfbc9..ad1734d7b3530 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c

[ ... ]

> @@ -2130,10 +2143,122 @@ static u64 __kvm_read_sanitised_id_reg(const str=
uct kvm_vcpu *vcpu,

[ ... ]

> +	case SYS_ID_AA64ISAR2_EL1:
> +		val &=3D ~(ID_AA64ISAR2_EL1_SYSINSTR_128 | ID_AA64ISAR2_EL1_MOPS |
> +			 ID_AA64ISAR2_EL1_APA3 | ID_AA64ISAR2_EL1_GPA3 |
> +			 ID_AA64ISAR2_EL1_ATS1A | ID_AA64ISAR2_EL1_WFxT);
> +		break;

[Severity: Low]
Should pvm_filter_id_reg() also filter ID_AA64ISAR3_EL1.LSUI?

This rests on an architecture detail that could not be confirmed from the
kernel source: do FEAT_LSUI instructions raise an UNDEFINED exception at
physical EL0 or depend on unvirtualized EL1 privilege controls?

__kvm_read_sanitised_id_reg() preserves ID_AA64ISAR3_EL1_LSUI, which
ftr_id_aa64isar3 marks FTR_HIDDEN for EL1 uaccess and futex use.  If
FEAT_LSUI cannot execute at physical EL0, a PVM guest kernel built with
CONFIG_ARM64_LSUI on an LSUI-capable host will see LSUI advertised and
take unhandled UNDEFINED exceptions.

[ ... ]

> +	case SYS_ID_AA64MMFR2_EL1:
> +		/* E0PD stays, to isolate the guest kernel from its EL0 */
> +		val &=3D ~(ID_AA64MMFR2_EL1_EVT | ID_AA64MMFR2_EL1_BBM |
> +			 ID_AA64MMFR2_EL1_ST | ID_AA64MMFR2_EL1_NV |
> +			 ID_AA64MMFR2_EL1_FWB | ID_AA64MMFR2_EL1_CCIDX |
> +			 ID_AA64MMFR2_EL1_VARange | ID_AA64MMFR2_EL1_IESB |
> +			 ID_AA64MMFR2_EL1_UAO | ID_AA64MMFR2_EL1_TTL |
> +			 ID_AA64MMFR2_EL1_IDS);
> +		val |=3D FIELD_PREP(ID_AA64MMFR2_EL1_TTL, 0b0001);
> +		break;

[Severity: Medium]
Is forcing ID_AA64MMFR2_EL1.TTL to 0b0001 in pvm_filter_id_reg() intended?

Because pvm_filter_id_reg() drives pvm_id_reg_writable_mask() and userspace
write validation, fixing TTL strips it from KVM_ARM_GET_REG_WRITABLE_MASKS
and makes KVM_SET_ONE_REG reject TTL=3D0 with -EINVAL.

Unlike limit_nv_id_reg(), which only sets TTL on reset while leaving it
writable, this also unconditionally synthesizes FEAT_TTL on hosts without
it and is not mentioned in the commit message.

> +	case SYS_ID_AA64MMFR3_EL1:
> +	case SYS_ID_AA64MMFR4_EL1:
> +	case SYS_ID_AA64ZFR0_EL1:
> +		val =3D 0;
> +		break;

[Severity: Medium]
Does zeroing SYS_ID_AA64MMFR4_EL1 advertise FEAT_E2H0 as implemented?

In arch/arm64/tools/sysreg, ID_AA64MMFR4_EL1.E2H0 is a signed field where
0b0000 means IMP and 0b1111 means NI.  Zeroing the register exposes E2H0
to guests and userspace even though EL2 is hidden, and makes
compute_resx_bits() see kvm_has_feat(kvm, FEAT_E2H0) as true.

As done for SYS_ID_AA64DFR0_EL1 above and ID_AA64MMFR4_EL1_NONZERO_NI in
arch/arm64/kvm/hyp/nvhe/sys_regs.c, this should set
SYS_FIELD_PREP_ENUM(ID_AA64MMFR4_EL1, E2H0, NI).

[ ... ]

> @@ -2644,6 +2795,9 @@ static int set_id_reg(struct kvm_vcpu *vcpu, const =
struct sys_reg_desc *rd,
>  	u32 id =3D reg_to_encoding(rd);
>  	int ret;
> =20
> +	if (is_pvm_mode() && val !=3D pvm_filter_id_reg(id, val))
> +		return -EINVAL;
> +
>  	mutex_lock(&vcpu->kvm->arch.config_lock);

[Severity: Low]
Can this check in set_id_reg() be dropped?

kvm_sys_reg_set_user() already rejects val !=3D pvm_filter_id_reg(id, val)
for every VM feature ID register before calling r->set_user(), and all
callers of set_id_reg() come through that path without altering a valid
value into an invalid one.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D32
