Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379318;
	b=NRsgEtuN/LW4i8X8GS7ennaT7pC4OqRCfXQcKtCNYx9k3Ls4S7GE9J5hzMmgYbic0V/A
	 kKscuxtPFWUT0NOOz/gC87WMdOMKIXQ+nMe6L6taqWJxnvz1yhwztUHMAjNKG8PNdTwnA
	 mo7B6gmf9vcRLOWRx+BMSKP5KY2OpOAimuaRuyYQdb0jyWJX7oxAYlIbABXJZaNP1UrBo
	 kUR4L4haSbG0vTxDgdnPgFZj2/Z3ioDGN6EUspvhR9MO7Srp4XSwy9srHTyS8Yk2v3sRm
	 cCIOwxvZvwPG9aPNO66QWt7h56dMfqAGwCAmFImsbX1JsBI1kFNGq5hevaSMT6dW4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379318;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VswoagrM69g4vAcG9H5q2mrWEygJMmWlv50rPgU9Whc=;
	b=2G8A67JuA0KVN+CgEzWNRD5Av5PIrKKMEzKhlihFAeDY1z4GoOxcRxu0TvFYWOV8G604
	 Hk/Ig5ENeSETSp6o2UojDbUtJyPdlbmLmCXF+RLd9Rps+Ghz7e2R81F90/Lrva0ZMlCwA
	 3D+yIQu+oa2INOZ/VVetb8J/n0P11lYd6Zj7FyeApjH6GsoSAULWfmJRz55FQ0iCRdqt5
	 11lC2zsbLfqtKOb61kdfvfahMMwlBCNjupEDC8UmN3uzLAbF+LF64Fv/7OEw/3m5KUPm8
	 R5oSZHPDhJroQdX3++Up6rJntLR2BfSzrhAOCoVyd2xkQliB/TtfY7z0Mb5O7in45aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BQva00WB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11273606A31A
	for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 13:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11273606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BQva00WB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6D70D497;
	Sun, 27 Dec 2026 05:48:27 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9537F3F632;
	Sun, 27 Dec 2026 05:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798379310; bh=W/plVHxINf+QJDENrgtCqheQ4x86lDK62Qwmf87EI8o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BQva00WBCFZT6BgXA4rptSoAoLSY1p1EMRjsAaSwCueJIiDDWedZ86LCiz1lF2kmn
	 zAI7pDGgytH4Fs7oTVLErhQkT7jq4iGYiH2uA7mYzfpY+lhx4Uc72Hm5ejOwvi+feM
	 5dyI+Ez7pHPiU2mj7/FJfcOy4u6q1Yg929eDBg0M=
Date: Sun, 27 Dec 2026 13:47:58 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Dan Carpenter <dan@pereq.eu>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
	=?utf-8?Q?Cl=C3=A9ment?= Blaudeau <clement@cryspen.com>, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/3] KVM: arm64: nv: Make non-shareable range TLBIs UNDEF
 if not advertised
Message-ID: <zymgpnwnwdbczqbmrf53ghqjhxjcodbpjyxf4awnthejiuiu3l@6dqxxvwt5yzd>
References: <20261216-nv-selftests-v1-0-edf9df930080@pereq.eu>
 <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>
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
In-Reply-To: <20261216-nv-selftests-v1-1-edf9df930080@pereq.eu>

On Wed, Dec 16, 2026 at 10:13:10AM +0300, Dan Carpenter wrote:
> CPUs which support nested virtualization also support range TLBIs.
> However, a VMM can turn this feature off by clearing ID_AA64ISAR0_EL1.TLB,

Also ID_AA64ISAR0_EL1.TLB < 2, but this is just a nit.

> so we test for that in kvm_supported_tlbi_ipas2_op().  The problem is that
> non-shareable range TLBIs weren't checked.
> 
> 	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7)
> 
> The "ONS" in "TLBI_CRm_IPAONS" stands for "Outer and Non-Shareable".  The
> Op2 values are RIPAS2E1OS (3) and RIPAS2LE1OS (7) which end in "OS" and
> are outer-shareable.  Add RIPAS2E1 (2) and RIPAS2LE1 (6), which are
> non-shareable, as well.  (The inner-shareable Op2 values were tested
> earlier in the function).
> 
> This probably does not have a large impact in the real world.  However,
> I need it to make my new selftest pass.
> 
> Fixes: 5d476ca57d7d ("KVM: arm64: nv: Add handling of range-based TLBI operations")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>  arch/arm64/kvm/sys_regs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
> index c84182e2d569..ba0a56f6550d 100644
> --- a/arch/arm64/kvm/sys_regs.c
> +++ b/arch/arm64/kvm/sys_regs.c
> @@ -4110,7 +4110,7 @@ static bool kvm_supported_tlbi_ipas2_op(struct kvm_vcpu *vpcu, u32 instr)
>  	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, OS))
>  		return false;
>  
> -	if (CRm == TLBI_CRm_IPAONS && (Op2 == 3 || Op2 == 7) &&
> +	if (CRm == TLBI_CRm_IPAONS && (Op2 == 2 || Op2 == 3 || Op2 == 6 || Op2 == 7) &&
>  	    !kvm_has_feat(kvm, ID_AA64ISAR0_EL1, TLB, RANGE))
>  		return false;
>  
> 
> -- 
> 2.53.0
> 

Either way:

Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
