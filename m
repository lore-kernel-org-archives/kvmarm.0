Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587676;
	b=kwKN/Qhxbussgnr5yyHK2ToHBcQXSUD3PvLhXBrp9Q5tvAjQlM6RKv3lKg5lF+IyFsKL
	 vPC5lH+R82psDvz3iOQPWDi1IMQ9povLR4qTOHrTiF+zQgjpozjCIAx6oabpr5tgqzPJk
	 S+wciHlUNbjCbc0gzV2HxQx3BwQwfSUW52DMx9G+l0vofPetG3BS6o5L4mdflAObKdi2A
	 ODdaMJRh+aheCpgkgrPajDLd6LTAgHf4+MZYPLaVqJWgmqhAOPnMV9MQA+2/3vR/4/oig
	 eGXx9WMVNt9bDHL0N0X1PV1pULjSEbbe1ym9Hb2B0dMZuIkn5fhye/WQhLUiakUPZyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587676;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sLM2JIjmCWWAMVEMafjfPBZzacnmsb2jECLldbrNnhM=;
	b=VZm1TSQP0l2nYXlXKg3cEWN6xQPNwjkBQ9EOhVa42pgTnB3dc9y0BCK3Wd4hqeHK9wrQ
	 CcCBnU3vnjgLxH6UouUyGTyFhMqDt4ZIEXwtFHT9D6hPGV/8vb5G5qiyFknpBOVMYn7wQ
	 DL05y9D8cSx/nxB0HdK70Lj4kMCj5DXlLkMV2CanrKjGl5TWio8a+wD401dUVLYVGbbpN
	 xe7if8tz0ZvXPAi/6/b7ZQKrIEOJAnR9V/NQkLvrF9VcqNniFlTri8R2XxuOkvI6iyGm2
	 3BdZodroJPwfYUSEGe9XxgJnc61DNyJlIVSN746TOJ/o2iMhSPXPjX+NlJ+o9zHkB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OskD56vJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52B2A606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 09:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B2A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OskD56vJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6F0E143D;
	Fri, 18 Dec 2026 01:54:31 -0800 (PST)
Received: from [10.57.32.195] (unknown [10.57.32.195])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 517743F632;
	Fri, 18 Dec 2026 01:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797587674; bh=Trvi63A2f27ZUNgDsXWdHB2PUBH1rvZjvPcdY/uD3Es=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OskD56vJOVjvWDKiyWGzlT4Mi5uXPkowqz9XzEEqRSKnrHwY590yLlOogoL3/PHSf
	 H0HkvULxQkVtgPI695rOASGIB56qXzpayGgfbI0yNiG0fl2xZ7kongvZ+QbFOPfaul
	 dZuMyo6qcIUtrnCJ73YVGEeT2m4JWFT0wsAuTJ7A=
Message-ID: <88c72d22-fd0b-4e23-913d-d609570798d2@arm.com>
Date: Fri, 18 Dec 2026 09:54:31 +0000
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
Subject: Re: [PATCH 02/11] KVM: arm64: Mask EL2-reserved bits on guest bitmap
 reads
Content-Language: en-GB
To: Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev
Cc: Marc Zyngier <maz@kernel.org>, Joey Gouly <joey.gouly@arm.com>,
 Zenghui Yu <yuzenghui@huawei.com>, Wei-Lin Chang <weilin.chang@arm.com>,
 Steffen Eiden <seiden@linux.ibm.com>, Fuad Tabba <fuad.tabba@linux.dev>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-3-oupton@kernel.org>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261218084411.1798759-3-oupton@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 08:44, Oliver Upton wrote:
> From: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> 
> MDCR_EL2.HPMN reserves event counters for EL2. Their bits in the PMU
> counter-enable, interrupt-enable, and overflow-status registers must
> read as zero at lower exception levels. The guest access handlers
> already mask writes, but return the raw bitmap on reads, exposing
> EL2-reserved state to the nested guest.
> 
> Apply the accessible counter mask to reads in all three handlers,
> covering both SET and CLR aliases. Leave the stored state and userspace
> migration accesses unchanged so EL2-reserved bits remain preserved.
> 
> Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
> Closes: https://sashiko.dev/#/patchset/20260914-hybrid-v10-0-92788053a691@rsg.ci.i.u-tokyo.ac.jp?part=6
> Signed-off-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
> Signed-off-by: Oliver Upton <oupton@kernel.org>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>

