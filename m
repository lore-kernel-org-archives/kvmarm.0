Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909196;
	b=wmWEtvoUrdZv0H9STGEr1E10iXMQDYKlTIaAHQ49GF+7o6rAacVFzdGMvJoH6vu9T/Vw
	 TqTxxrk7+WlNmi3zKJLseLEGd94dZxysipvC1pqT0MD7Wt10BrUJKACeMdYC8tsKs1GKu
	 zwysIOimJtTUL90fg0bnPLPd7rymkniaV1cLbJBhLHapQeOkUKHfJ3aA1QYHtIT9XujiY
	 NFZZVdMmChMoeqdf3n2R3trkNOMVVSoFxQlYlIGaLLR+RpCPLyHD3D3GMhl9KNIZ+3XMm
	 WBSOcFtUg72AYdqVj6+oeRKG1qnmwN6faeFxpHOAHQXQ1HPp9MWe92cyipkrge7VFMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909196;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=TkWV9ZBiL4ZzznXOfDM/KbhEEZgxF1ZFm0eQC8N5ab4=;
	b=J+RhSWlfJ9YRIWI3j0olAwa3LV14DfpYjeFKJXdNIWGx873Wmnz3ByJgztI2OroAjgt6
	 Jzli7iYQSv6wsPqatkMqjfFJ0k4gxjWwmen5JtsaIF9tGkLfOhoTYANGVyoSTQtLXuLIf
	 /Z4301NPZyoPzrmY0s0iIPQmyyHRXw3nENPJKiG/YIH0ba4VhdCkjjEQTzttUb+N7XgIt
	 +50EGWeU6NTGsfMfcr8zHSKpS9YLOxUYuRJTaeVPZULHh413JZL1nfoW6ea3efCmuMEUG
	 6PBbVnzXIvLySU4CXTA38aeTDkwIDRoy8jSO+EZVXcl9ZevSMH42iwR73p7WcbasVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJPfELbZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA23606A31D;
	Thu, 10 Dec 2026 13:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJPfELbZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E422C1F00936;
	Thu, 10 Dec 2026 13:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909196;
	bh=TkWV9ZBiL4ZzznXOfDM/KbhEEZgxF1ZFm0eQC8N5ab4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=AJPfELbZK1BVimFWbcz2qLZBS28r6lFS4qcJNRET/YFrYDzAHc/Wd4Rj5BvGPe618
	 q2kK5yNFayDiN/t7CE7wfsnMWhZOLgUJaGEJiBlpiXtVr1giR3A9jJJ4oKGA0CPR4H
	 YX9FOCOALUmorSFe6yU/cgA1KOAHR8HBxo+F0ZW/WpzEEdlIZ+rS1xjFPyrA3eJBxk
	 KDKj83Kpb3+e4XmFFHsoPjofwD372rNEb08KzDFc7ldZjZM6HjJ1wuMTSCjVIpgSzx
	 hS6XdmNa2QzNcktoIdYpK4e1EKa2j9QuewURPHQ654ZhDoJFGdCr440WoYBloJrO7g
	 pfhaQhUlNv57w==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 58C85198004A;
	Thu, 10 Dec 2026 08:26:34 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 08:26:34 -0500
X-ME-Sender: <xms:iKgaa90N_0gWKII7AgWfxyMrIZLy7UUY0IEEJcJo2qvIbyuOsEMAlA>
    <xme:iKgaa-5IWIR0Z5LuKkvMIi-11SlQzSR--boxVGvFk0nVnclK_hhMrA-XBNDIVWtHW
    e-2L949trxR9DXoRrmB3D9U3BIaUiBTY-oXX7XL1ZlJWErUSEePkZ4Z>
X-ME-Proxy-Cause: dmFkZTFh7/Ew13LFIxP83f8ajyQvH4gNR9Ade/zSA3fv340VVpEMYeIqtB7crr30yL+0Zm
    4HmHnYc2m2DoDkN5WcxtIG/K1yblqC/O+xirlC1ZWL/zL0zyUPEHRpHk6zGNfnPPfj7485
    rqN+00oruEXYf0xNtrPbgmhOtDxuDuMER3IDiZRzuFwJZY6C0PtPGRdSFmr04j9KtQ3bXI
    pa7TU/XPFQvpmNgYDZozNkiqy3uP2usedZIqr4eXPdS7n9g/2ufb+MLyKPuY5qMHw47eVH
    8Qmag2yT5QkbQoHIOyFS/bhwwpRjnnp0iuQKcp+cNr3FK/zYts1hEDThSjt1H4//wQYTIm
    vf4y8Cedr6eJAwmlToY6+ohnx1wbLZqLqH0593i9oLfgPuWdazpcnsLGqSYp5LXJHuKnCV
    g0o04aTgec03cgyOQ7nwwBOl7Y09oQ6ywFvG2JmtbPhFWprBriBUPFhhT03o4sKlc/DE79
    RdZe+IIAbHPixud9FU7NBkzmglRIAElDX4R2PvrrrK2LVeqr2q1i8DvrTaVH/0UlfXjdoZ
    Oquw/y/uDfWuIC9gAq59+A7wLJP4xcS6uFvKh+fGAxB20esZhe1hoKrnzDTq4NC9GQoxEW
    FH7gqXIsGuNd8pWeKHxCz0uTpFKExK3H9S8zKTaPB4ei8zSwd58M874mCdow
X-ME-Proxy: <xmx:iqgaa5JgAzbFpr2Dz6HDGDnNK1Kb0AoyL9QnZERG_P98R5M4kqUaXw>
    <xmx:iqgaa_JntB_M1qishqfDjqMD5E5rgm828fznw_muz0St0EdJtFfEVA>
    <xmx:iqgaa4U8imwy8KTicREgmnmHKQx2bwNUhUhrUNN0jzuUbYPHv7OZjA>
    <xmx:iqgaa4lAj2qvRL5EjQIYQeKu771f30jC7lkTLGChjZAK1lKxiN0xhw>
    <xmx:iqgaa-ngCOI_pZkDvVPYDqH9ecnVtnI6MB4CkkqKe3gYOdqqKtUjiBAW>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7A24832A009C; Thu, 10 Dec 2026 08:26:32 -0500 (EST)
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
X-ThreadId: AynYxqJdoONg
Date: Thu, 10 Dec 2026 14:26:12 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org
Message-Id: <626b5fa7-0189-4bbf-acbc-c4e4dcdeac66@app.fastmail.com>
In-Reply-To: <sashiko-outbox-247564@kernel.org>
References: <20261203095703.655796-1-arnd@kernel.org>
 <20261203095703.655796-4-arnd@kernel.org> <sashiko-outbox-247564@kernel.org>
Subject: Re: [PATCH v3 3/4] arm64: add HWCAP3_LS64_ACCDATA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 3, 2026, at 11:19, sashiko-bot@kernel.org wrote:

>>  
>> +HWCAP3_LS64_ACCDATA
>> +    Functionality implied by ID_AA64ISAR1_EL1.LS64 >= 0b0011.
>> +    Note that the function of instruction st64bv0 requires support
>> +    by CPU, system and target (device) memory location and a matching
>> +    device driver.  HWCAP3_LS64_ACCDATA implies the support of CPU only.
>> +    The kernel uses ACCDATA_EL1 to supply the Process Address Space ID
>> +    (PASID) of the calling process. The CPU replaces bits [31:0] of the
>> +    64-byte store data with this value. st64bv0 can only be used after
>
> [Severity: Low]
> This rests on an arm64 architectural detail that could not be confirmed
> from the kernel source: does st64bv0 transmit ACCDATA_EL1[31:0] as
> separate transaction metadata alongside the 64-byte store payload rather
> than overwriting bits [31:0] of the 64-byte store data?
>
> If so, this documentation would mislead userspace about how to lay out
> its 64-byte st64bv0 work descriptors.
>> +    a device driver has bound the process address space to a device that
>> +    supports this instruction.  Any other I/O access raises SIGBUS with
>> +    si_code == BUS_OBJERR.
>
> [Severity: Low]
> Does this overstate when SIGBUS with si_code == BUS_OBJERR is raised?
>
> Only trapped st64bv0 instructions inject SIGBUS/BUS_OBJERR in
> do_el0_other(), not general I/O accesses.
> Furthermore, once
> try_enable_st64bv0() sets SCTLR_EL1_EnAS0 for a thread, it is not
> cleared on iommu_sva_unbind_device(), so later st64bv0 accesses by that
> thread to unbound or unsupported mappings no longer trap to
> do_el0_other() and are not guaranteed to raise SIGBUS.
> Also, ID_AA64ISAR1_EL1.LS64 >= 0b0011 is the only entry in this file
> using >= instead of the idreg.field == val convention described in
> Section 2.

I rewrote this bit now:

HWCAP3_LS64_ACCDATA
    Functionality implied by ID_AA64ISAR1_EL1.LS64 == 0b0011.
    Note that the function of instruction st64bv0 requires support
    by CPU, system and target (device) memory location and a matching
    device driver.  HWCAP3_LS64_ACCDATA implies only the support in
    CPU and the kernel.
    If HWCAP3_LS64_ACCDATA is available but the current task
    has never mmapped an corresponding device, st64bv0 signals
    SIGBUS instead of writing the status to the result register.

>> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
>> index 866385b490eb7..8f874e344e52d 100644
>> --- a/arch/arm64/kernel/cpufeature.c
>> +++ b/arch/arm64/kernel/cpufeature.c
>> @@ -3223,6 +3223,7 @@ static const struct arm64_cpu_capabilities arm64_elf_hwcaps[] = {
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, DGH, IMP, CAP_HWCAP, KERNEL_HWCAP_DGH),
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, I8MM, IMP, CAP_HWCAP, KERNEL_HWCAP_I8MM),
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64, CAP_HWCAP, KERNEL_HWCAP_LS64),
>> +	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA, CAP_HWCAP, KERNEL_HWCAP_LS64_ACCDATA),
>
> [Severity: Medium]
> As reported by Catalin Marinas on v2 [1], should this entry and
> system_supports_ls64_accdata() be gated on CONFIG_ARM64_LS64_ACCDATA?
>
> With CONFIG_IOMMU_SVA=y and CONFIG_ARM64_LS64_ACCDATA=n, in-tree SVA
> drivers such as uacce still bind via iommu_sva_bind_device() without
> checking CONFIG_ARM64_LS64_ACCDATA, while userspace sees
> HWCAP3_LS64_ACCDATA set with no way to tell that kernel ACCDATA_EL1
> support is compiled out.  Issuing st64bv0 then unconditionally fails
> with SIGBUS (BUS_OBJERR) in try_enable_st64bv0().
>
> Guarding both the arm64_elf_hwcaps[] entry with #ifdef
> CONFIG_ARM64_LS64_ACCDATA and system_supports_ls64_accdata() with
> IS_ENABLED(CONFIG_ARM64_LS64_ACCDATA) would match the other
> Kconfig-gated EL0 features in this table.

I have gone back and forth on this a few times now in order to
get to the most consistent way. The next version will be:

- enable HWCAP if both CPU and kernel support the feature
- if HWCAP is disabled, always produce SIGILL for st64bv0
- if HWCAP is enabled but PASID is not enabled for this task,
  produce SIGBUS
- if HWCAP and PASID are both functional, st64bv0 does not
  trap but return a status code to indicate whether it worked.

> [Severity: Critical]
> Once userspace discovers HWCAP3_LS64_ACCDATA and executes st64bv0, can
> ls64_accdata_thread_switch() dereference a NULL next->mm on task exit?

Addressed in patch 2.

     Arnd
