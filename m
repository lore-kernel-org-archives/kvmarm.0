Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998893;
	b=3ZGSLXItSb+IyxzlX1R4ob4DeKUNo9siaKCd5jOkkS9Z3QS8zLsvN3DUwC/2UDxZ9SQU
	 XPdn1TgaSVvkQjHomOQtzZ+NZ/Lv7m+Zabm87k/7tUD67XnVoBy08PaxleR64gJ/0fPPF
	 gm/NMB++P0k55aYfWufVKpKuLJq5YKfL8aabmxwVo/+NTamysINpy0bord4deXSNzmphh
	 H3vxxm95v/jgI7xP2h+A7Op1dvNAgI+LJ84X3DqAEBeRWL2nfJz1GIJ7QOOA7DNyMbR1W
	 LNnrH/JxDtCwP1FCjCs7s3XWCrDWUaAaD3bCGvIlRFdzUqyzY2K/WP4hZ1+BvU+X1ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c/yw71gLr1OhfwdMT2K4Jb8bmxEIHJHBOcxaAQk3vP4=;
	b=03lfpDfCTPbDF98db1Rbgqo7nnu0oMPLfQD88h+kldMplyBWPswFfpinXZ4pSfGrPSYm
	 LarJsMXDw8MU6A4Gswaz3p6dOjQdh8KDOtRR4dMB8Qo6l1UZKuYg7YRqIwq0w+fM2n5Gh
	 imBPrtuBGF+0XkYDja06cznjgdLJZaW8nMOaWbAZjdA3m/49X/NhxJzKg0YeLUCCWHlOe
	 g8rCjKhn/Ji6MnHrxXt6QK7y1l32jmIpIKuZoNZMjZAKpV6C1sF3U6gXHu362V/bvoWoZ
	 iC7Y+4MiZDY3/iGv3Lsjml1n8UAAK262JkOtkvCSL6AXTSdr5sIGyaKiGlrs3H48RBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJsdanFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65890606A337;
	Wed, 23 Dec 2026 04:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJsdanFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE621F000DA;
	Wed, 23 Dec 2026 04:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998893;
	bh=c/yw71gLr1OhfwdMT2K4Jb8bmxEIHJHBOcxaAQk3vP4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DJsdanFc3sQ9H+ii10MUVveFyRXbfx+i4jSi3Snvp6ordt5/TOvhI3NbL9rLXcMYP
	 oUerPPoRm2SlZXyLAwFqobrPax7r/VvGgxavoRXWOZX5zemgHVL3XfglKB5wbeW40D
	 u5HXhYIluei+TgDQEUt5DefvoPySDO/XVEe8DkttCScrSKy+HDy5BxR3a12GaG5ixZ
	 rpirEZOliz9j6xCeceLvQupRT145gkLnRlPbKvaWK7mAuXa/C+wY0kmLPZt0ZULtJ+
	 EKEpqYf1PEfRkqN+ZykJRiSuJ0EhkgATOEyDTiSeJDpqTty5V5rCGs/2SOwHFzoPLO
	 pmj+fWT1I7OGA==
Message-ID: <sashiko-outbox-285447@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 22/86] KVM: arm64: pvm: Handle system register traps
 and SYS instructions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunkun Jiang" <jiangkunkun@huawei.com>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261223032939.2588-23-jiangkunkun@huawei.com>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
 <20261223032939.2588-23-jiangkunkun@huawei.com>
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
Date: Wed, 23 Dec 2026 04:08:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: esr.h guards sysreg_to_esr_sys64_iss() with __ASSEMBLY__
  before types.h
--

commit 3e265d430ea418549ea619ffdd59451e02998d33
Author: Kunkun Jiang <jiangkunkun@huawei.com>

KVM: arm64: pvm: Handle system register traps and SYS instructions

This commit reconstructs SYS64 syndromes from trapped MRS, MSR, and SYS
instructions in PVM mode so they can reuse kvm_handle_sys_reg(), and adds
a .pvm_access dispatch path in perform_access().

> diff --git a/arch/arm64/include/asm/esr.h b/arch/arm64/include/asm/esr.h
> index a584f88dbaf90..cb59698bc04f1 100644
> --- a/arch/arm64/include/asm/esr.h
> +++ b/arch/arm64/include/asm/esr.h
> @@ -242,6 +242,15 @@
>  					 ((crn) << ESR_ELx_SYS64_ISS_CRN_SHIFT) | \
>  					 ((crm) << ESR_ELx_SYS64_ISS_CRM_SHIFT))
> =20
> +#ifndef __ASSEMBLY__
> +static inline u64 sysreg_to_esr_sys64_iss(u32 reg)
> +{
> +	return ESR_ELx_SYS64_ISS_SYS_VAL(sys_reg_Op0(reg), sys_reg_Op1(reg),
> +					 sys_reg_Op2(reg), sys_reg_CRn(reg),
> +					 sys_reg_CRm(reg));
> +}
> +#endif

[Severity: Low]
Should sysreg_to_esr_sys64_iss() live in the existing #ifndef __ASSEMBLER__
section later in this header?

Using #ifndef __ASSEMBLY__ breaks assembly units that rely on __ASSEMBLER__
without -D__ASSEMBLY__ (including s390 builds that share this header), and
defining the helper here uses u64 and u32 before linux/types.h is included.
Moving it after #include <linux/types.h> avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223032939.2588=
-1-jiangkunkun@huawei.com?part=3D22
