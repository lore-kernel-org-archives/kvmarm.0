Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990598;
	b=Nx2r4lBQbmLmmhajnp2j3B+qPDnaFoFD1Wc2459oEUPBFJcEow0no0Q91I5R9vFI/kYB
	 eBDKuy16qQDWROmHf8zDCcpFxFBmQ0C+eAqSqqQG/A7o5FMOnw5pHzgPaaT6aoeHff8LL
	 X7rQjN8JWhGJ3Ko/iXiTsVMQULgyiy7kLVm/EzmwrxtHSt1dlXYQyyhyqr2GaEhv2K7Pg
	 REImJ1ax7PBaTViMMdviMtiwmA1FgsGNhk/p20LQEOrpNVFKv5QqeWMW0zpVY2hRUrGwN
	 MnJC5AFnYlk1v5qm1PDPfNw4fqzvwvtAuhwo/AcSaMjJoXgH8R4j/np7r14qkb4i7ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990598;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=uNTDga+zuFwGVCUygX/ac0Z7M8nSPDVjqmdZAQrY6ZM=;
	b=sXWPG66NlFMLO6l8kKIeLnVOsyJavCSmZ9f4CV12bze8zMLCBGhFjHjz0kqDehXGmJjS
	 32HdVrOtlKVSxWqMr45N2X8hTbk/Pwuhu9uOrnhyvBDbs3Q8ZOjS0tgQOZtyo7Ef+PniF
	 KmQ4U/XWog12x4x0xYc9UJOwNF5Jlgr3FRasgOlrXy7mJGHZjYBBffkVb2XLqvMUKw4yh
	 7QRK0adHpbZ/656nnbPXM4iPm1hKtbIhZ6mpphZBAcukK5V3vNSm1gvJ13iEcDnlxMMzn
	 L+vDCd3GabtH4Dr64qjcjIxiukdH+hMzrMhkf+1BePbQLILLBAyhz9AAcy1m9l0TW4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2xi5Ubr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D93606A31D;
	Fri, 11 Dec 2026 12:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2xi5Ubr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8B4B1F0092B;
	Fri, 11 Dec 2026 12:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990598;
	bh=uNTDga+zuFwGVCUygX/ac0Z7M8nSPDVjqmdZAQrY6ZM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=M2xi5Ubr2zWomuIbbIqDbX8Q8uAXR2VJWtMeMN2crE8uj6jz7McDEUpQL/F9V5a3/
	 J6hROfp711YIU8COvqDr0XviuAoqr4tVjSZKkLJMZ4zmdgYEIfj88Owx9jspGCBp7g
	 TMehXEabt7M48Oww6scjcDtG8i+PMtDUn2YN4S3XjfWVerYG79T2BtKcl9Tbb1xl3n
	 X+Xi4nNcILIk7weh6NOXuPkbfalwRNMYaKGTr3YuHshpCgi8o1MNZo7oSJpI6/hhb/
	 axmzmoH0HKxWhNQid8JXqYU+54a9NUuvnl6hZleZXABQcIdidSLsva81RX3nGZAeKv
	 G9CKtQOPQUzhQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 35812198003A;
	Fri, 11 Dec 2026 07:03:16 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 07:03:16 -0500
X-ME-Sender: <xms:guYba1AaM6pUTwjeA7J5y4agE-8VaoM6Kc7My2k-E782JRVKkev8HQ>
    <xme:guYba-XntN7Vk7njHMvDyI2gAi_RdJ5gRo6rq0LTMzCgGlAmU6KbiNgzUQ3MHRe_O
    wT3fLVmNoYtmcYwqoCQhDbg58Xi-U5xFaINJGG0EdObSg1LWQz1yDnlnA>
X-ME-Proxy-Cause: dmFkZTF0fqOLwLVITo65/U10GV6AjhM6fETOkFu1VpUahRKh4SjQrFHe1ik7h8Mi9r77Yf
    r6V8QwNpIoNy6VAYhklzEqAW4Ypyq8KnBB4FsfEF0mU7xSo/PpnceyPW/SBTkKUtwR53qg
    glAaD+1qlsfXpi28IfR/JGr6Gbf1XbSn2j5emZq3CPFJkxVGlSc837fgdvjyFozsxNBmqd
    VCk7oso749CxCbq1CzGtc15Sc6UxZf4bDz/XH0/wEXlKFsIk024yTOU9VHU4SSsHb/Vj6j
    v5ew13+uTvVzzRQrHEJfhuXEmlgwP/Y89SKxOchu1mzOIJzZ3wVruMCbRktHpC3vYx+pif
    4WmaLf4+CzeuRcoCoMjXQLLAMiiWzanNG5lVzzR6mwE+GJlkyx+tktCfm6Wbu1kgLEpHpD
    NFMPKWk872SXHykHzSKpIWO0oUqdL4UHmpMTxYjPkJbeDSa446xvucQ0/bB6ELlgfnDIJj
    4UBKdnukVUBn5KcK2uSWrDJ2NfVzXccmVo4V3xq6MnjKaFX0CHjHXGPvGM/jQVRjcxdTO9
    gbH5LxoblCJ3Bvn+EvYH85+Ig2oJoMJ2UJBjcKpUo19xA05iGi9czy0sZwU70OB1vDkvRj
    IHr/3CyePcyl6ejrZP9OW28C1DYgWa0Hcy/DFdmi2mCMd+fZs1uGVea1sBwA
X-ME-Proxy: <xmx:hOYba-1Kh0f8IwUjnvsfKIK-naZFLHbeLg6j5TdusVVjNugv_Yqcow>
    <xmx:hOYba0wW2ZFKaI-QHvoTOrbo-kID6PWj5SMZ0wG8xLe8VYSkfTaFVA>
    <xmx:hOYbawshSuLpBia40VcLbNr4nR4xUzdaoU_q-CX9Jdf9o-uuSd6jtg>
    <xmx:hOYba2xjUdd0iC70NBXpJWAh_bZpCkD9vsmqwOCQuff9KfF2bTQTvQ>
    <xmx:hOYbazAsAIPkHJEZh0A62JLsYozMDKI38Y1zx-_cxbJQSzKBRUodKo8S>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E0B8F32A009C; Fri, 11 Dec 2026 07:03:14 -0500 (EST)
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
X-ThreadId: Axe8Lkh99XnV
Date: Fri, 11 Dec 2026 13:02:53 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
Message-Id: <55455b56-6c5d-4d65-86d1-f1b72015424d@app.fastmail.com>
In-Reply-To: <sashiko-outbox-261427@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-4-arnd@kernel.org> <sashiko-outbox-261427@kernel.org>
Subject: Re: [PATCH v4 3/4] arm64: add HWCAP3_LS64_ACCDATA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 16:19, sashiko-bot@kernel.org wrote:
>
> [Severity: Low]
> Does the "Functionality implied by ID_AA64ISAR1_EL1.LS64 == 0b0011." wording
> imply that FEAT_LS64_V (st64bv) is available to userspace?

I would think that the architectural definition of st64bv is clear enough
in saying that it is not permissible at el0. Leaving unchanged.

> [ ... ]
>
>> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
>> index 866385b490eb7..8f874e344e52d 100644
>> --- a/arch/arm64/kernel/cpufeature.c
>> +++ b/arch/arm64/kernel/cpufeature.c
>> @@ -3223,6 +3223,7 @@ static const struct arm64_cpu_capabilities arm64_elf_hwcaps[] = {
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, DGH, IMP, CAP_HWCAP, KERNEL_HWCAP_DGH),
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, I8MM, IMP, CAP_HWCAP, KERNEL_HWCAP_I8MM),
>>  	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64, CAP_HWCAP, KERNEL_HWCAP_LS64),
>> +	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA, CAP_HWCAP, KERNEL_HWCAP_LS64_ACCDATA),
>>  	HWCAP_CAP(ID_AA64ISAR2_EL1, LUT, IMP, CAP_HWCAP, KERNEL_HWCAP_LUT),
>>  	HWCAP_CAP(ID_AA64ISAR3_EL1, FAMINMAX, IMP, CAP_HWCAP, KERNEL_HWCAP_FAMINMAX),
>>  	HWCAP_CAP(ID_AA64ISAR3_EL1, LSFE, IMP, CAP_HWCAP, KERNEL_HWCAP_LSFE),
>
> [Severity: Medium]
> Should this arm64_elf_hwcaps[] entry be guarded by
> #ifdef CONFIG_ARM64_LS64_ACCDATA, like the other Kconfig-gated features in
> this table?

I thought I had added this already. Fixed now.

> In the earlier commit "arm64: dynamically enable st64bv0 for SVA" in this
> series, does deactivate_ls64_accdata() leak hardware SCTLR_EL1.EnAS0 and the
> old PASID in ACCDATA_EL1 across exit() and execve()?

> Because deactivate_ls64_accdata() clears SCTLR_EL1_EnAS0 only in
> tsk->thread.sctlr_user without calling update_sctlr_el1(), software state and
> hardware SCTLR_EL1 become desynchronized.

fixed

> [Severity: Low]
> In the earlier commit "arm64: kvm: save and restore ACCDATA_EL1 if used by
> host" in this series, does ctxt_has_accdata() rely on an ARM64 architectural
> guarantee that FEAT_LS64_ACCDATA implies FEAT_FGT and FEAT_HCX?

yes, this is still fine based on the ARMv8.7 architecture definition.

> [Severity: Low]
> In the earlier commit "arm64: dynamically enable st64bv0 for SVA" in this
> series, does the FEAT_LS64_ACCDATA section in
> Documentation/arch/arm64/booting.rst omit HFGRTR_EL2.nACCDATA_EL1 (bit 50)
> and HFGWTR_EL2.nACCDATA_EL1 (bit 50)?

fixed.

     Arnd
