Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059457;
	b=sH1tocH+iPjZZJpBdOvLM1DS9TgL5Rwx+QuRI8ypUU1t0USz4ESJLRvNOkMPOxg1vm7k
	 D7ELeYKEauZZw/5TE2HeG9g9abJK3W2877OcsASJ3fbbnES9O+F1FtagZCJXgQwJbAtFj
	 SluLemwFyjgPAIHZDWM6lFJgq1aMVP5vBy12ZzCBfU58GXp5D2/R4DCy5rEgo+rkpn+hI
	 K15stHVPyZNKu8forM260O92/nzACffzGngy+PsFu09tQlav6rfN0+qwRoZfe9u1hnCkk
	 alGNRoMF4kcrQK7wcSOctuR0xGuTFlFcRcpF1G7h9qYCWqdx3AkYMIaM54nSujIfBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059457;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Xa20c5T9nf9bBeXM2nt5uKtrgfrQ+RAtPE5zHHiRw9Y=;
	b=rnzQnKy6z8XXJz6aLkTaMeHwEm0jBrQBijmm09UMvW4mZ4HzmHU8w5lQti7qiHJtN11L
	 ZFe+VH65DvQTVOmxPvMRJmB54QsO3Adz2MO9xh95baKRySCIpsAoeGRM/1p6hC1Z7Q688
	 xC+leF15FOB8ftEOR57pClkPX0HGZywWatL/q4zYZLVE3B233IbKflV8s+IzBOvoTfgUl
	 lHVEuNJZB+QgwI8zYYpjjNc0lkvCWTgQWqYqXeC/hA3igE3hNX/Q/fEp2F8aYnHrsVRxH
	 IDqLkytG1GFvdp8e8wJBOgjxzdExM2qVzj+iCo4htIOs38uRJYeRwqm+rZ3cFXzEuFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IwcX6f8Z;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C0D3606A339
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 17:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C0D3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IwcX6f8Z
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0418F1595;
	Mon, 30 Nov 2026 09:24:13 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id ABFBE3F86F;
	Mon, 30 Nov 2026 09:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059455; bh=5biLJy+lf0JqGAy0dg5z3SIifkK/WhlUbq8XaVClyqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=IwcX6f8Z/iDRwq1rLZMQJilsZJzUbUr6Cu+D3so/99CnBnsPSbQpzcLCsHt7SHxin
	 sys7bF1AR0EUTCZOVy72QRX2s1q02a2/MZt/fWbJ4kl3AC6ZpAzjHTHVeQTWvEXACV
	 8B5jyg70mOnqMzuRKeVrR5FBytikjmgSGlZd5Ggg=
Date: Mon, 30 Nov 2026 17:24:08 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Arnd Bergmann <arnd@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, Arnd Bergmann <arnd@arndb.de>,
	apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>, Marc Zyngier <maz@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>, rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <sven@linux.ibm.com>, Will Deacon <will@kernel.org>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] arm64: dynamically enable st64bv0 for SVA
Message-ID: <aw2xOFFqAXsx_Nqd@arm.com>
References: <20261126155339.1349218-1-arnd@kernel.org>
 <20261126155339.1349218-2-arnd@kernel.org>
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
In-Reply-To: <20261126155339.1349218-2-arnd@kernel.org>

Hi Arnd,

(BTW, you dropped all cc from the cover letter in subsequent patches,
re-adding them; forgot --cc-cover?)

On Thu, Nov 26, 2026 at 04:53:37PM +0100, Arnd Bergmann wrote:
> diff --git a/arch/arm64/include/asm/el2_setup.h b/arch/arm64/include/asm/el2_setup.h
> index 12a500181291..56b4b68407a9 100644
> --- a/arch/arm64/include/asm/el2_setup.h
> +++ b/arch/arm64/include/asm/el2_setup.h
> @@ -93,6 +93,9 @@
>  	cmp	x1, #ID_AA64ISAR1_EL1_LS64_LS64_V
>  	b.lt	.Lset_hcrx_\@
>  	orr	x0, x0, #HCRX_EL2_EnASR
> +	cmp	x1, #ID_AA64ISAR1_EL1_LS64_LS64_ACCDATA
> +	b.lt	.Lset_hcrx_\@
> +	orr	x0, x0, #HCRX_EL2_EnAS0

As reported by Siddharth (and Sashiko), we need to disable the
ACCDATA_EL1 fine-grained traps (HFG{R,W}TR_EL2.nACCDATA_EL1) in
__init_el2_fgt, similar to the existing PIE/POE/GCS blocks. Otherwise on
an nVHE/pKVM host the ACCDATA_EL1 write in try_enable_st64bv0() traps to
EL2 and hits the BUG() in handle_trap(). We should also add a note in
booting.rst for cases where the kernel is entered at EL1 (HCRX_EL2.EnAS0
and the nACCDATA_EL1 bits).

> diff --git a/arch/arm64/include/asm/mmu_context.h b/arch/arm64/include/asm/mmu_context.h
> index 803b68758152..1eb171cd546e 100644
> --- a/arch/arm64/include/asm/mmu_context.h
> +++ b/arch/arm64/include/asm/mmu_context.h
> @@ -16,6 +16,7 @@
>  #include <linux/mm_types.h>
>  #include <linux/pgtable.h>
>  #include <linux/pkeys.h>
> +#include <linux/iommu.h>
>  
>  #include <asm/cacheflush.h>
>  #include <asm/cpufeature.h>
> @@ -247,6 +248,20 @@ static inline void __switch_mm(struct mm_struct *next)
>  	check_and_switch_context(next);
>  }
>  
> +/* switch to PASID if new task has enabled st64bv0 */
> +static inline void switch_iommu_mm(struct mm_struct *mm, struct task_struct *tsk)
> +{
> +	u32 pasid;
> +
> +	if (!IS_ENABLED(CONFIG_IOMMU_SVA) ||
> +	    !(tsk->thread.sctlr_user & SCTLR_EL1_EnAS0))
> +		return;
> +
> +	pasid = mm_get_enqcmd_pasid(mm);
> +	if (pasid != IOMMU_PASID_INVALID)
> +		write_sysreg_s(pasid, SYS_ACCDATA_EL1);
> +}
> +
>  static inline void
>  switch_mm(struct mm_struct *prev, struct mm_struct *next,
>  	  struct task_struct *tsk)
> @@ -254,6 +269,8 @@ switch_mm(struct mm_struct *prev, struct mm_struct *next,
>  	if (prev != next)
>  		__switch_mm(next);
>  
> +	switch_iommu_mm(next, tsk);

I don't think switch_mm() is the right place for this. Even if the PASID
is per-mm, this function is about per-thread state (EnAS0, ACCDATA_EL1).
I'd prefer something like ls64_accdata_thread_switch() called from
__switch_to().

> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
> index d6391ab20db3..b69943bfa297 100644
> --- a/arch/arm64/kernel/traps.c
> +++ b/arch/arm64/kernel/traps.c
> @@ -13,6 +13,7 @@
>  #include <linux/kprobes.h>
>  #include <linux/spinlock.h>
>  #include <linux/uaccess.h>
> +#include <linux/iommu.h>
>  #include <linux/hardirq.h>
>  #include <linux/kdebug.h>
>  #include <linux/module.h>
> @@ -543,6 +544,63 @@ void do_el1_mops(struct pt_regs *regs, unsigned long esr)
>  	kernel_fastforward_single_step(regs);
>  }
>  
> +/*
> + * PASID/ACCDATA is shared by the entire mm, while sctlr_el1
> + * is maintained per thread. Keep things simple and enable
> + * ACCDATA dynamically on first access if the feature is
> + * available and a valid pasid is set.
> + *
> + * After exiting back to userspace, the st64bv0 instruction
> + * should no longer trap.
> + */
> +static bool try_enable_st64bv0(struct pt_regs *regs, unsigned long esr)
> +{
> +	u32 pasid;
> +	u64 sctlr;
> +
> +	/* unexpectedly already enabled, signal bus error */
> +	if (current->thread.sctlr_user & SCTLR_EL1_EnAS0)
> +		return false;
> +
> +	/* no PASID set, disallow */
> +	pasid = mm_get_enqcmd_pasid(current->mm);
> +	if (pasid == IOMMU_PASID_INVALID)
> +		return false;
> +
> +	preempt_disable();
> +	write_sysreg_s(pasid, SYS_ACCDATA_EL1);
> +	sctlr = current->thread.sctlr_user;
> +	sctlr |= SCTLR_EL1_EnAS0;
> +	current->thread.sctlr_user = sctlr;
> +	update_sctlr_el1(sctlr);
> +	preempt_enable();
> +
> +	return true;
> +}

Nit: are regs and esr used in later patches? They are unused here.

> +
> +void do_el0_other(struct pt_regs *regs, unsigned long esr)
> +{
> +	switch (ESR_ELx_ISS(esr)) {
> +	case ESR_ELx_ISS_OTHER_ST64BV0:
> +		if (!system_supports_ls64_accdata())
> +			break;
> +
> +		if (try_enable_st64bv0(regs, esr))
> +			return;
> +
> +		force_signal_inject(SIGBUS, BUS_OBJERR, regs->pc, 0);
> +		break;

As mentioned by Sashiko, with this 'break' we end up injecting two
signals. So better to just return here.

> +
> +	case ESR_ELx_ISS_OTHER_ST64BV:
> +	case ESR_ELx_ISS_OTHER_LDST64B:
> +	default:
> +		break;
> +	}
> +
> +	/* Treat all other "other" trapping instructions as illegal opcode */
> +	force_signal_inject(SIGILL, ILL_ILLOPC, regs->pc, 0);

Prior to this patch, we passed the esr_context to the user signal
handler via bad_el0_sync(). You could pass esr as the last argument or
just reuse bad_el0_sync().

> diff --git a/arch/arm64/tools/sysreg b/arch/arm64/tools/sysreg
> index 28d319e63d8f..7612bacdb018 100644
> --- a/arch/arm64/tools/sysreg
> +++ b/arch/arm64/tools/sysreg
> @@ -3707,6 +3707,11 @@ Sysreg	TPIDR_EL1	3	0	13	0	4
>  Field	63:0	ThreadID
>  EndSysreg
>  
> +Sysreg	ACCDATA_EL1	3	0	13	0	5
> +Res0	63:32
> +Field	31:0	ACCDATA
> +EndSysreg

It makes sense to define this but I think we should remove the
equivalent in asm/sysreg.h.

-- 
Catalin
