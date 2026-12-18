Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588625;
	b=k7RmSCQdCgsIHfPPcXp9vm7ivNxYuqse2B9QJVwQR8bH9QInk1OBUp44Cae3FhGI73R/
	 PqQhsuqPCkDnr+jnwKC6CsDEXGvMW4TGI/pAlftGznGsVETOm+uC/UlRfCau0V+4pXubr
	 pnjgNPNbPsRwUEDBTqxj2Ap7S+wEOQ/67ojnf2z12n5y07sUcVytQ92Hhzqqe3aBxnBBa
	 l4tEMF2miOogoDr1ucQ2AsSW9xqRMuipkdGRciZtEyPRQRYo+gyJe1h0RfkZRS6TC/Mh7
	 JF7nPmehKgeXtWiwAL4Vks1qwtT3Xc2N8p+8hoQAi98iU9hqfOgKi3FCkkp1/JN4jog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588625;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T+FTBMt1aqvCtEL5qhHc4DRvi75dxFkW4Y3KeUAxr0g=;
	b=SuuHazmtPjaEkk3gyvRKbxagzwCZGUYI+rcI3+MIMlfaGOmsI1AWwBYqZ1ht4/4v4GMF
	 D5eXh00kNaLNN9Em3DIYB0uwjAKNCgARAGzr4WoGX8cTNupWzDIAx8g/RXChVAbWT8v/A
	 KXiYPvasb2eLm4TDNr32JHiY7P1T+VIAaN0g7wP7AqCcm5YjNFsW1dBSSqi7Dt3aV5/TG
	 T/VkXkdvTW8LuGC5DhngK4yO4qh88g89bfr+CccvwLnvRaz7DymHc43T1EjuikGBNVt6o
	 ZXJ7lzEB8sotbXXwRlZTSSDIQbjmGMBUT9iBHkYj/pAvNZpiWmLPPNeypRz3ARFR6Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jgyi+zmm;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC888606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 10:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC888606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jgyi+zmm
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6652E143D;
	Fri, 18 Dec 2026 02:10:21 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C5B163F86F;
	Fri, 18 Dec 2026 02:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797588624; bh=Au8Rn8aIU4R9jEoDURv9bIWMcrsclgGuDPS2xOqu5UQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Jgyi+zmmlGLev2Rp6CbcGWzxWX26Jatrl6Hf/sPbWZjygDsKITjrI/6zx5+bOL0fb
	 6L7KR+it0T7cAy5bOVTFefY/ntxF+b4rggc25541sHxvNTAZXuh9THLj2sqYsILz60
	 ONAkERqo4cVSIwknrL02QtIi5fVevlfNOx3rd5OM=
Message-ID: <37f97899-0cc5-4ea3-a161-16575d7781af@arm.com>
Date: Fri, 18 Dec 2026 10:10:21 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/11] KVM: arm64: Keep implemented counter mask
 EL-independent
Content-Language: en-GB
To: Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Wei-Lin Chang <weilin.chang@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <fuad.tabba@linux.dev>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-4-oupton@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261218084411.1798759-4-oupton@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 08:44, Oliver Upton wrote:
> From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> 
> kvm_pmu_implemented_counter_mask() derives the counter count from
> kvm_vcpu_read_pmcr(). For a nested vCPU outside EL2, PMCR_EL0.N reflects
> MDCR_EL2.HPMN instead of the VM-wide counter count.
> 
> Consequently, processing a PMU reload while the saved context is L2 can
> clear and fail to recreate state for counters reserved for EL2.
> 
> Build the implemented counter mask from nr_pmu_counters instead. Keep
> the EL-dependent HPMN restriction in
> kvm_pmu_accessible_counter_mask(), where it controls guest access.
> 
> Fixes: 600f6fa5c90c ("KVM: arm64: Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
> Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Oliver Upton <oupton@kernel.org>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


