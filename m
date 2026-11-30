Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061782;
	b=uLckSrvMdyWEBClZeJE57VWslq3yvzs3TdTiX9gOjT5JXCxJ/ffn4qHQOMl8Vz8tyT0Y
	 YsDyRvqvcSKoVEZX97HUTlLdmRCBIhhdlqdM8xvdOP5uUjZB8KAjmyJYyok57rYQT3yFx
	 JyQ4gVBUJ7po81T1Y0cCzyvmAvBM9xDhZs1K6y1WIDi3ApHcjfOndvmvF8sMG3eFlcYSt
	 K8/BhuN0bQOSaTVnvMpWl7QYF63KWKbLquttD1RDwQrB4XwM7aWcB/UF72/nkLD7I0StL
	 KTeGJwTq58gn3xbEl9XnBU97n38qJtVrBVsiYciAXP6EHVoJIdNXWDx1mLyuW2o1I4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061782;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sQ05FHIarWJMy1IrAOnSk/6CVWRLmzZ48YwJuqN9n3g=;
	b=hJoy8P62enICr0dDAl5zhWuO0gvtjxYKg+ZxnOdggcw8YhMZE6b4jbS43AWgEJrectyT
	 oXEPODl+sIDpwWFPQPpvCYmJuQkzTmmbIH2ooqyKFAeGE6yUNXtzK2rFMCHNAATQtQr/f
	 USyWTPQQFi0XufohpCtr2uXyf2/uULELZjcLgfqL+bKA5oVID4Wx1TxtcnM7o8POfuac2
	 AN/5oYHsoqXkEatcO/MUuFhgdy32o3iszDrq6Xgl4bM2jDPmB6Yr8XLfE2Hk34Q0UDVUr
	 ALv2IgAfdVWmoxtiZU0wJuN7oet3XjHHW2oN4nDX4suUkGugO1COnwwjOXreeediNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YUn6u2kT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A9BE606A332
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 18:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9BE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YUn6u2kT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B51C61655;
	Mon, 30 Nov 2026 10:02:57 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B90503F86F;
	Mon, 30 Nov 2026 10:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796061780; bh=LU++7KCXMX7VFufm81kC4yGU6LZDKRkMjOx/ydHAjwM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YUn6u2kTP+jEgNktOwxkKkgJBW8oMxCk1ZToPKsq3xUnIyS4Cz/ly5Ab/Z6YTslrj
	 mO4iYZLexCgSrcgx5rsE+3Ov5hj1VHhLF++vZN7gKToh50m/zympdxBxW3ccY/Z73A
	 j1BT+OZHPGfZ7zh2fTKHGjfvWGavYhDugMoXUe8A=
Date: Mon, 30 Nov 2026 18:02:52 +0000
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
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] arm64: add HWCAP3_LS64_ACCDATA
Message-ID: <aw26TP1HH-oo1kjf@arm.com>
References: <20261126155339.1349218-1-arnd@kernel.org>
 <20261126155339.1349218-3-arnd@kernel.org>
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
In-Reply-To: <20261126155339.1349218-3-arnd@kernel.org>

On Thu, Nov 26, 2026 at 04:53:38PM +0100, Arnd Bergmann wrote:
> diff --git a/Documentation/arch/arm64/elf_hwcaps.rst b/Documentation/arch/arm64/elf_hwcaps.rst
> index f60ca5612daa..f63035696654 100644
> --- a/Documentation/arch/arm64/elf_hwcaps.rst
> +++ b/Documentation/arch/arm64/elf_hwcaps.rst
> @@ -478,6 +478,13 @@ HWCAP3_SVE_LUT6
>      Functionality implied by ID_AA64PFR0_EL1.SVE == 0b0001 and
>      ID_AA64ISAR2_EL1.LUT == 0b0010.
>  
> +HWCAP3_LS64_ACCDATA
> +    Functionality implied by ID_AA64ISAR1_EL1.LS64 >= 0b0011. Note that
> +    the function of instruction st64bv0 requires support by CPU, system
> +    and target (device) memory location and HWCAP3_LS64_ACCDATA implies
> +    the support of CPU. User should only use st64bv0 on supported target
> +    (device) memory location, otherwise fallback to the non-atomic
> +    alternatives.

Not sure where to document it but without a device and PASID the
instruction will trigger SIGBUS. I'm not even sure the fallback to
non-atomic alternatives is appropriate since user has no knowledge of
PASIDs. Something like (feel free to reword):

    Functionality implied by ID_AA64ISAR1_EL1.LS64 >= 0b0011. Note that
    the function of instruction st64bv0 requires support by CPU, system
    and target (device) memory location and HWCAP3_LS64_ACCDATA implies
    the support of CPU only.

    The kernel uses ACCDATA_EL1 to supply the Process Address Space ID
    (PASID) of the calling process. The CPU replaces bits [31:0] of the
    64-byte store data with this value. st64bv0 can only be used after a
    device driver has bound the process address space to a device that
    takes the PASID from the store payload. Otherwise, the instruction
    raises SIGBUS with si_code == BUS_OBJERR.

But a bit more below before deciding what this HWCAP means:

> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
> index c88ea4b93138..dcbe024284e0 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -3223,6 +3223,7 @@ static const struct arm64_cpu_capabilities arm64_elf_hwcaps[] = {
>  	HWCAP_CAP(ID_AA64ISAR1_EL1, DGH, IMP, CAP_HWCAP, KERNEL_HWCAP_DGH),
>  	HWCAP_CAP(ID_AA64ISAR1_EL1, I8MM, IMP, CAP_HWCAP, KERNEL_HWCAP_I8MM),
>  	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64, CAP_HWCAP, KERNEL_HWCAP_LS64),
> +	HWCAP_CAP(ID_AA64ISAR1_EL1, LS64, LS64_ACCDATA, CAP_HWCAP, KERNEL_HWCAP_LS64_ACCDATA),

This HWCAP is advertised even with CONFIG_IOMMU_SVA=n but in such
configuration we'll get a SIGILL rather than SIGBUS since
system_supports_ls64_accdata() is false. It feels a bit inconsistent:
HWCAP_CAP() above suggests it's a CPU only feature but the behaviour,
SIGBUS etc. depends on the kernel configuration.

We could make this a CPU feature only (irrespective of iommu) but then
we'd need to inform the user somehow that PASIDs get passed to the
device. The easiest is to add #ifdef around this with a dedicated
CONFIG_ARM64_LS64_ACCDATA option which depends on IOMMU_SVA (same with
system_supports_ls64_accdata()).

-- 
Catalin
