Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910767;
	b=WtDBx3HJk9gjUQ1uzKxbhCD44yWEMhbuWU0/eoBiDUVIuowSP2ZAjAh9Bfy1GN6iP63O
	 TmqMQz3VxnEhK/nWcUEG10axSZ5A8dJLku78l+axvQsn/rJXeoKTbLkR2U/wiApsY4H5K
	 VkwHV+j55Znp7CJBRtA2BYKBcPbu/HICsYXREtBvm4pbw40mRRXE+EyR8Y2Wjjw94/wyJ
	 jqhtIRNOyT/TgV8tBnWPY+ioPOHYPKXBZXrUYPLcmRUBEdAr2P4fkbYT2ZFLNpVhs0Clh
	 iu8IkozCEWX9tqB2xVhLmM70q5mkV/n6dKBrkaIB1Hrj7F41OqhaIZqtzzoznqi8VxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910767;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=UW5oz8iqbIEHsqh0hj5iy/rmXdKIehdpPBYmP1OueDQ=;
	b=4H9IG9DcCbh8T0FBaHDd5zGFDRHFZc5WADCnxcWzjKPRQ8VF37XrvtlMO3ovSuc2VvcW
	 Ruop4GJRzlpUIHE61Nmsat58sVcTsqoh+stRXmHcggDlkR15b/st2E258jB4KwSTbNvBe
	 GTKZ+JQC3jmbVBZmIcDzTwjCNIU4Gx+FqOg6l1MhDXznmH31WF4Y0ea3m0RGCHAbqjuhN
	 QbJv/RiRuSQ0RQllwVeKNLNmfHG6ZHxbSBTSYKa0YqtfPr3JE66fn8I20XC5jY8V9XiMi
	 tGdPcti3lhpIFxy4Vtza/kTQqegJYdmJoDT7jm5NBP5stDr0BtvyBJoxe1p5lkdpXCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx7Mauuv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6AA606A325;
	Thu, 10 Dec 2026 13:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx7Mauuv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9941F00A04;
	Thu, 10 Dec 2026 13:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910767;
	bh=UW5oz8iqbIEHsqh0hj5iy/rmXdKIehdpPBYmP1OueDQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=hx7MauuvHUb489t1/pAXLDS3Qonc7h/A5B8xwuYvYzzsggGhQRRTKzu7fJjhItYlf
	 tNEDSHzTm3HLp/Q5YJlOs0VN5PwGnUG0E3eYglTR83yXmx4yM4L1ZXIpm39coXwWwl
	 uDDmvEe+ilmDaFZVZdWyfeoIZ/SD1GDBiHk566lWCAa+DQUVSLKtJ5Pcq2DM4C8lBy
	 hudYu5RofcibTPcvgFtiZ9z7jwzGM+FGdeTHbV47KccH6rp/N2xURjz4nKYBV1A0x7
	 rKnRPdNrI2p02ybj0owZT2KsoAK7JR7X5X/FRXmYg1C0wpKg1NEgQQMZzmcUU4F3OF
	 StufRlxxRVs2g==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3EF02198003A;
	Thu, 10 Dec 2026 08:52:45 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 08:52:45 -0500
X-ME-Sender: <xms:q64aayvK_bIBPF9SC_BiDx8hdDP-O7VeUVWRHBZ62Kqp561jfZEm6Q>
    <xme:q64aaySK5L5-jCIfSUV3Pfsyizko0k2pfttGuu6M9X5KyPVhOknhcNTWuvE5RG8tm
    uY-swWYKg7eQH2ClfR5qA2LWbH2fSX8c8Cd0DLpBYbIDc1z8fj82aLt3w>
X-ME-Proxy-Cause: dmFkZTFZcYkALExoXrMoXrffoi+EbOZ9N2WAMokpNISGF0FZJlkvyyk3ppWTPmdGvh0lKB
    pGPsgkr+Dd6VGSuEAXwPn9cswUSReGWV/XzWTpBjmtkIZfvE9iLLWPFXqpcB7EY9ek06n2
    K7JNjbzFz3IcFvPAxbaOA4aXyEgGg+3Bnj/Yt4WErTtiazWwNg/Rqs+XyNOAxKdAh6cN0n
    c4A+1Yx/qqQXFWsXo4LDPYxncChvS4cyKCREeOittXupMz8jew8VeToBlBo0hJZi95mYKN
    dy7QMWhJldqLp0pNZ1QFI3j8kvpGTb0v8mkuYAOcDP/6OHldPDrLHYXrOYVMWGe7U3/SRq
    kIjF8wG4pa3+m85Eb0Pec385+3iVMgYhSB1DYlhevHFOjxaM3Pmy9cnvQT4FrSAIF2mJWh
    JjfsW8l04WFppCDMkvtVgQBLYflS66h/Ph3g6FX8r2OlQIgqq8ZROqTXpDSYic0ynCOi/t
    AZPEp4bB28l+JAc8WfCiyNuQPcYnAVD/pYCOALu52pDMr/eGjArNRyrM0AKfKq19+RKmX3
    Xq+fonV6FfJIuERih5FeP4nM50ygpxPCudVaoWVeNBeMpJ0Xd1WIsiqicf5KeQhPXxhYLm
    MCUUny2kvLKGLndTSOyNjFa53h6G47AiTSUzIzwK+3byGePqzDTAkKGdJN7w
X-ME-Proxy: <xmx:ra4aa0DqShYbSRrB1_MmTyKt8gsECoqpv4tM9dZyPoDa8dCHRRR-ag>
    <xmx:ra4aawhbRLREtLv1ZLLzDNfTnKI4m8_FcDnj1hdb_UA3_6JZo5Zdnw>
    <xmx:ra4aa-OAgi5pT3Y1UbnrzAapMSl44-PciyS_pPvRcK41uU5DzToGGQ>
    <xmx:ra4aa4_QWJnGgXeexkKdyJHvX7ORD52HO-kUPmuqKSInbhbs49Mibg>
    <xmx:ra4aa3eXyN5m9XNGGXo1bdlp80ZkxOTJUwEtTxSr51RB2NwOaKFEdvwT>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id AD2AB32A009E; Thu, 10 Dec 2026 08:52:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A6tt7sxF6Q_s
Date: Thu, 10 Dec 2026 14:52:12 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>,
 linux-arm-kernel@lists.infradead.org,
 "Catalin Marinas" <catalin.marinas@arm.com>
Message-Id: <a492f085-8fe9-4762-b5a1-b959ab6475b4@app.fastmail.com>
In-Reply-To: <sashiko-outbox-247571@kernel.org>
References: <20261203095703.655796-1-arnd@kernel.org>
 <20261203095703.655796-3-arnd@kernel.org> <sashiko-outbox-247571@kernel.org>
Subject: Re: [PATCH v3 2/4] arm64: dynamically enable st64bv0 for SVA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 3, 2026, at 11:26, sashiko-bot@kernel.org wrote:

>> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
>> index f28c54007cf9f..c4f555e04348a 100644
>> --- a/arch/arm64/Kconfig
>> +++ b/arch/arm64/Kconfig
>> @@ -2309,6 +2309,19 @@ config ARM64_EPAN
>>  
>>  	  The feature is detected at runtime, and will remain disabled
>>  	  if the cpu does not implement the feature.
>> +
>> +config ARM64_LS64_ACCDATA
>> +	bool "Enable support for 64-byte EL0 stores with status (LS64_ACCDATA)"
>> +	depends on IOMMU_SVA
>> +	default y
>
> [Severity: Low]
> Does enabling CONFIG_ARM64_LS64_ACCDATA cause unnecessary host
> ACCDATA_EL1 save/restore in KVM when a guest does not use the feature?
>
> In commit "arm64: kvm: save and restore ACCDATA_EL1 if used by host",
> ctxt_has_accdata() returns IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) early
> for host contexts before checking the guest's feature set.  As a result,
> KVM saves and restores SYS_ACCDATA_EL1 on every VHE vcpu_load/vcpu_put
> and nVHE VM-entry/exit even when the guest does not expose
> FEAT_LS64_ACCDATA and traps any access.
>
> Returning false only when !ctxt_is_guest(ctxt) &&
> !IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) and falling through to
> kvm_has_feat() would avoid those redundant host register accesses.

Addressed now in reply to the same comment on patch 1.

> [Severity: Low]
> As reported by Catalin Marinas on v2 [1], should
> Documentation/arch/arm64/booting.rst also document the EL2 requirements
> for FEAT_LS64_ACCDATA when the kernel is entered at EL1?
>
> booting.rst already documents HCRX_EL2.EnALS and HCRX_EL2.EnASR for
> FEAT_LS64 and FEAT_LS64_V, but omits HCRX_EL2.EnAS0 (bit 0) and
> HFGRTR_EL2.nACCDATA_EL1 / HFGWTR_EL2.nACCDATA_EL1 (bit 50).  Without
> this, firmware or hypervisors entering Linux at EL1 may leave these
> traps enabled.

Done

>> +/* switch PASID if new task has enabled st64bv0 */
>> +static void ls64_accdata_thread_switch(struct task_struct *next)
>> +{
>> +	u32 pasid;
>> +
>> +	if (!(next->thread.sctlr_user & SCTLR_EL1_EnAS0))
>> +		return;
>> +
>> +	pasid = mm_get_enqcmd_pasid(next->mm);
>> +	if (pasid != IOMMU_PASID_INVALID)
>> +		write_sysreg_s(pasid, SYS_ACCDATA_EL1);
>> +}
>
> [Severity: Critical]
> Can ls64_accdata_thread_switch() cause a NULL pointer dereference on
> next->mm when an exiting task is scheduled back in?
>
> SCTLR_EL1_EnAS0 is not cleared on task exit, so it stays set after
> do_exit() -> exit_mm() clears current->mm during sleepable teardown
> like exit_files().  When the task is rescheduled, __switch_to() passes
> NULL to mm_get_enqcmd_pasid(), which dereferences mm->iommu_mm.

Right.

> ls64_accdata_suspend_exit() in arch/arm64/kernel/suspend.c also passes
> current->mm without a NULL check and writes SYS_ACCDATA_EL1 without
> checking for IOMMU_PASID_INVALID.

I don't think this can be hit in practice since an exiting task would
have no way of entering cpu suspend.

> Guarding next->mm (and clearing SCTLR_EL1_EnAS0 in deactivate_mm()),
> along with checking current->mm and IOMMU_PASID_INVALID in
> ls64_accdata_suspend_exit(), would prevent the crash.

I tried a few things and didn't like any of them, this version was
the best I could come up with:

--- a/arch/arm64/include/asm/mmu_context.h
+++ b/arch/arm64/include/asm/mmu_context.h
@@ -313,11 +313,25 @@ static inline bool arch_vma_access_permitted(struct vm_area_struct *vma,
        return por_el0_allows_pkey(vma_pkey(vma), write, execute);
 }
 
+#ifdef CONFIG_ARM64_LS64_ACCDATA
+static inline void deactivate_mm_pasid(struct task_struct *tsk)
+{
+       preempt_disable();
+       tsk->thread.sctlr_user &= ~SCTLR_EL1_EnAS0;
+       preempt_enable();
+}
+#else
+static inline void deactivate_mm_pasid(struct task_struct *tsk)
+{
+}
+#endif
+
 #define deactivate_mm deactivate_mm
 static inline void deactivate_mm(struct task_struct *tsk,
                        struct mm_struct *mm)
 {
        gcs_free(tsk);
+       deactivate_mm_pasid(tsk);
 }
 
It would be nice if that could be done in exit_thread(), which
is in the same place as the other added code, but that still
leaves a window with current->mm==NULL.

As far as I can tell, clearing SCTLR_EL1_EnAS0 does take care
of both ls64_accdata_suspend_exit() and ls64_accdata_thread_switch()
without the need to add a NULL check in the hot path.

>> diff --git a/arch/arm64/kernel/traps.c b/arch/arm64/kernel/traps.c
>> index d6391ab20db38..2ba9344c35606 100644
>> --- a/arch/arm64/kernel/traps.c
>> +++ b/arch/arm64/kernel/traps.c
>
> [ ... ]
>
>> +void do_el0_other(struct pt_regs *regs, unsigned long esr)
>> +{
>> +	switch (ESR_ELx_ISS(esr)) {
>> +	case ESR_ELx_ISS_OTHER_ST64BV0:
>> +		if (!system_supports_ls64_accdata())
>> +			break;
>> +
>> +		if (try_enable_st64bv0())
>> +			return;
>> +
>> +		force_signal_inject(SIGBUS, BUS_OBJERR, regs->pc, 0);
>> +		return;
>
> [Severity: Low]
> Does force_signal_inject() have a description for SIGBUS?
>
> Its switch statement only handles SIGILL and SIGSEGV, so an unhandled
> SIGBUS from st64bv0 falls through to default and logs "unknown or
> unrecoverable error" when show_unhandled_signals is enabled.  Adding a
> SIGBUS case to force_signal_inject() would fix the log message.

I've changed the signal delivery to 

+               arm64_notify_die("st64bv0 without a valid PASID",
+                                regs, SIGBUS, BUS_OBJERR, regs->pc, 0);

with an explicit message now.

>> +
>> +	case ESR_ELx_ISS_OTHER_ST64BV:
>> +	case ESR_ELx_ISS_OTHER_LDST64B:
>> +	default:
>> +		break;
>> +	}
>> +
>> +	/* Treat all other "other" trapping instructions as illegal opcode */
>> +	force_signal_inject(SIGILL, ILL_ILLOPC, regs->pc, 0);
>> +}
>
> [Severity: Medium]
> As reported by Catalin Marinas on v2 [1], does passing 0 instead of esr
> here drop struct esr_context from the SIGILL signal frame?
>
> Previously, unhandled ESR_ELx_EC_OTHER traps fell through to
> bad_el0_sync(regs, 0, esr), which saved esr in
> current->thread.fault_code so setup_sigframe() included esr_context.
> Passing esr as the fourth argument or reusing bad_el0_sync() would
> preserve the existing userspace behavior.
>
> [1] https://lore.kernel.org/r/aw2xOFFqAXsx_Nqd@arm.com

I'm still unsure about this one: most of the trap handlers use
a plain '0' here and the esr layout format depends on the
exact trap conditions, so I'm worried that passing the plain
esr would lead to userspace misinterpreting the contents, or
getting access to information that it should not have.

The esr could be added here later, but then I would suggest
also going through all other callers of force_signal_inject()
that have an esr value available but pass zero.

      Arnd
