Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057378;
	b=5m/m3B1Fxl0kqaReDz5Gl8yUDo4JStDS89730/4sCDMBG53hLw6r8VAOE0xoACsaUf53
	 4WE3aso/bGwEgEUnmhBS9xVwQncI6s6HCRNeRSVOTolUgGU1aCdVt22NHpiT/chvrxEw3
	 aF2NFnH/IS1J+rm64wEwZIyso7zty6G68SXSoV5+z8Kiwp30Tfqf4gaBjUA3JV8fsuFwt
	 MJCbXxeIjlNLPQXUK2WFyUBs+5RL5LforPYtmZQL1/Fh4ZEXBchfs4mL/nPM0N4c7y/eR
	 BDJP7fF6UhCUlcV+5pkywt9y9ubuUhghroP9Vf8YR/+ajKL9Gbf3AmwJFrOu9FKKlvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=5uHPzLUg/fPvxtGICtW4IDm/eeFz0McI4aMZ/pdyjOw=;
	b=Cxkcat9NqLihkVibG5/c6zbwd8O+QJe3SHkttfz/qQWR6dpRs7mtOiXUA3Dh4qBbDWwD
	 fRkdx4yncgdMiWasgJMJ6QjbWsDPRdMLcdWnjmhC2GcQ5vVuVJoIydW7U/k8B8S8btl4i
	 Nkj4wBhWnL3HXY9PUrlhdtCvd+g4KIaHfTmjfhRFupKW8ALuuC6jpEohfatw9/wiCFLKC
	 7p2Wd+Wu1dRzKEd/jR1ZAEY/nYTsP26CtKVXaeeWiLusLYCdcSsRqRXhL8HP79dMs5Frc
	 wAb4wFy9SVnsmO/bp7I4J7nuzrI5FQ+8dB6wYce5qOwCkEY/ugMAhjApYml/mHX1Nyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="AHLiT9b/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13B09606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 16:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B09606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AHLiT9b/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 82F1D1575;
	Mon, 30 Nov 2026 08:49:34 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D0CF73F632;
	Mon, 30 Nov 2026 08:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796057377; bh=0dvtg0IWRe5DzM53vZlBCRgx2JXs8KIggXkla52Pdhk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AHLiT9b/PMzSSzzXqgJkKu1TKcDmNiDACdFUyes+hlL1DQ26H92j2t83cTFugUZ5R
	 r5ik294tcnJ54buErKItOiQPvBb5835bBDtY0sazKQC6txBG5u/14TvpUEAbMgzjky
	 ZjBHuHUVBEjaQZc/9FzkhUM/aUo9gqm4ayyS+Vmw=
From: Leonardo Bras <leo.bras@arm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Leonardo Bras <leo.bras@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Peter Maydell <peter.maydell@linaro.org>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvmarm@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v22 03/16] KVM: arm64: Manage GCS access and registers for guests
Date: Mon, 30 Nov 2026 16:49:24 +0000
Message-ID: <aw2pE1a1aIPOD4RY@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-arm64-gcs-v22-3-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org> <20261130-arm64-gcs-v22-3-80454edf47ea@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 04:35:44PM +0000, Mark Brown wrote:
> GCS introduces a number of system registers, on systems with GCS we need
> to context switch them and expose them to VMMs to allow guests to use
> GCS, including forwarding of traps for the EL2 registers with nested
> guests.
> 
> Since the effects of GCSCR_ELx.EXLOCKEN are not controlled by
> HCRX_EL2.GCSEn we always load GCSCR_EL1 for guests, even if they are not
> using GCS.
> 
> In order to allow guests to use GCS we also need to configure
> HCRX_EL2.GCSEn, if this is not set GCS instructions will be noops and
> CHKFEAT will report GCS as disabled.
> 
> Signed-off-by: Mark Brown <broonie@kernel.org>


As per [1], feel free to add my R-b.

Thx,
Leo

[1]https://lore.kernel.org/all/aphSYqKrgUq5Qycu@LeoBrasDK/
