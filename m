Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014610;
	b=KH3Sdhh/K/JyCenwV5MWoobTjJRA/nD/K6rlCq7NP5hcCizP83oGczTUZhW545HoJjpG
	 pLc29+nuPkMSCY4FkFIlFIBMRpSp6E39jUQHH2J0HNk3rZQBVl6RQRetcuZ4MEWjKK9ey
	 tGgsv0y488Pxw0Qn+X0ljOhERk4hTCnV+QelfxPQE1MuMJHyJKirNYrwzg90pRkv/47u6
	 fOr/Jcf4JcYeLNl1yigxfNl+IKpmK1VEprKPOVT/n6g+R9H7R2trpFfwmgnZ0xMuXAB+P
	 P1160XU0p2PdYSk5ewSFKb/AzjkqoVFnPfnt5T0CztXgXz5WWZ9SaCllXvo7WOTCiGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2YQ/gOwVDhRXQJ6Oldv42in1jgjXM+YeV9gPBJBJfHQ=;
	b=mTscjVwUUqpXUKPCKtbdiikVxJtDT73guHh0v8ELCl+4PnGtTBv8fWMU95Vuv8jSFKfO
	 8KwxIbfOoJE1UgjIEyPgcl/UJ15HXv0XtCkDGWFB/vJkM8pU6D0Fz7alN6aHxQ1fQUSU4
	 cfEZsDqfXHdisiS/TNj3y/4Agi8LA26MipScbNKGq/spQsopjGsnEc7ErrFBs2cxI5QI0
	 s8gZ9NtuJF7eR3nChcI06n6MPgdnaMYlabNpZvb0qTf+QpxKYfMu/HD/JA3JXJt1exOpF
	 GrxyUCHq9QU4odJHSPTIKDvtjlc68qqiNCzq3kL4pHw+dnHK4S90jiXPb+S4fcvQ2lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=as1MPprF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAEE7606A331
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAEE7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=as1MPprF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A2E41476;
	Fri, 11 Dec 2026 10:43:26 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EDA223F632;
	Fri, 11 Dec 2026 10:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797014609; bh=GXyLV9HFumNrgJtgVEpU+IMaE/12J6j7WmCnAo9iujw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=as1MPprF7RoPZkWxBf4dXYsuJFJ8H0p2BaWxNMz+Kq0fW/PIoJuznts/475UWOkso
	 uTk0whUHI8EpaQFTviOMbSxFC1mDhdM4SpPVEAiKElL+cI3CNYUnYROgRzcYk/UW6E
	 rlrJUBPFcQZ0PHfLGaGiiiAvMRzdV+ZexlSbpIYo=
Date: Fri, 11 Dec 2026 18:43:23 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>, apais@microsoft.com,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, hargar@linux.microsoft.com,
	Joey Gouly <joey.gouly@arm.com>, Marc Zyngier <maz@kernel.org>,
	Navneet Singh <navneetsingh@microsoft.com>,
	Oliver Upton <oupton@kernel.org>, rlmenge@gmail.com,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Zhou Wang <wangzhou1@hisilicon.com>, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dynamically enable st64bv0 for SVA
Message-ID: <axxESxfh0eDz8dJZ@arm.com>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-3-arnd@kernel.org>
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
In-Reply-To: <20261210145406.2786343-3-arnd@kernel.org>

On Thu, Dec 10, 2026 at 03:54:04PM +0100, Arnd Bergmann wrote:
> +void do_el0_other(struct pt_regs *regs, unsigned long esr)
> +{
> +	switch (ESR_ELx_ISS(esr)) {
> +	case ESR_ELx_ISS_OTHER_ST64BV0:
> +		if (!system_supports_ls64_accdata())
> +			break;
> +
> +		if (try_enable_st64bv0())
> +			return;
> +
> +		arm64_notify_die("st64bv0 without a valid PASID",
> +				 regs, SIGBUS, BUS_OBJERR, regs->pc, 0);
> +		return;
> +
> +	case ESR_ELx_ISS_OTHER_ST64BV:
> +	case ESR_ELx_ISS_OTHER_LDST64B:
> +	default:
> +		break;
> +	}
> +
> +	/* Treat all other "other" trapping instructions as illegal opcode */
> +	force_signal_inject(SIGILL, ILL_ILLOPC, regs->pc, 0);

I think we should pass the ESR as the last argument here. Before this
series, an EL0 ST64BV trap went through bad_el0_sync(), so the SIGILL
frame included an esr_context record. Passing zero here drops that
record.

We originally added esr_context for instruction emulators handling
SIGSEGV and SIGBUS. Later changes exposed it on some other paths (not
sure they were all intentional). A signal delivery doesn't always have a
valid hardware ESR associated with it or the ESR isn't meaningful for
that exception.

The new SIGBUS above is because Linux couldn't enable the instruction
for the thread, so passing zero on that path seems appropriate (ESR
wouldn't be meaningful to the user).

-- 
Catalin
