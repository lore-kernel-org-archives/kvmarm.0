Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398581;
	b=NNFaPuYdEkPXShEs23FbrLoIzykRl7UfnYKGJFyB8sHzStoRzKz7q8OCEDF+gnuNmAzw
	 A8Wusq7HI3F3HntTMIrYJfwViDabsC0TAL/2bYYEtaadF/+ORHWuA4d5pf7u4Xc0mHT6G
	 8pTHurVztFxo35tjJLPXqJ71sONQy86xUfnFT7+DE9uPEx+KJXjp7m+M7DshGGIMlEqfU
	 rrnhYrHjU4t4+GcNqHDeWDiZYiQncKgLzMWHkXPkg7ft5lN1F30AWcOm9SJ4MGvfjFX3r
	 5QsJAcQlJCiiziMNFPbQT1lhY5Mk86GaFVfIgzYFqg+6lqr2UQYqXtpV3bl8sQFEGwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398581;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=6l4tt65M3OCxHjs9Pm0ZymjQBmdgnMpzzZy2D5M+PKE=;
	b=QgUir0+mKVFEimKc4zLv6W4hEMTo58zRvhKa9KCtZ2KEXfK4YYXdq0kATTjo+cbbvMMe
	 /HPPHjLcRK5URYrIYHiWhmWQRk1ABKyGo9KmptG0g932pXLJzY4VgJLcoIOi8/tZogGtl
	 TDD5IJpoaulMayoRVHPJH9MPY/FV2Fk4AFhmD1NeSH/t6LbesH2FIUMKyuncXj0sceKdf
	 J6mY98nhCp8x46a67xfggkzEfkt7M1j7mMbQq+xZdrIvqk6MWfMXRPeXxMouFDnVSitPN
	 T3geCsqA6yrqOCVNDX2xupb4RdPFx69k2wAnmwztpZS7cGZgpMaAzhU8Sj97JIVBK5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw9xOUMq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212CB606A336;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw9xOUMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620201F00897;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=6l4tt65M3OCxHjs9Pm0ZymjQBmdgnMpzzZy2D5M+PKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fw9xOUMqxyzkzugs5gRnCU4lokVD2wjDRWMQ8hLyffVTZdZTdW9OmffvU6AU2z8ao
	 JXzdnfQGmzDeBpPl8XNBuNWd3fOWRxcOtowQlVMvWUDtDzcb1TVEpxkf4H5AYYhzPn
	 ehTevmE4DMtbhtcFHjyAEY8NcqvpLAXi060U2ve2B4Cq1XGDs08TPZ7OkQwLQKSAgQ
	 ow7Ipu/jMnPYoz4bi43CyfTIGvnJYD3NFWQTzBqO83OuIFq/k/42xgMJdIICEDM1x/
	 6eI6iKTBZ3DzCbHRTbYnMoMgGxtBm0J8C8soOhKIy+gDxBqiDh4vrGw7fzzFreGgHw
	 rqPiXeSA7DD8g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKc-00000007BHq-13yl;
	Fri, 04 Dec 2026 15:36:18 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Ben Avison <bavison@riscosopen.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Akihiko Odaki <akihiko.odaki@daynix.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1
Date: Fri,  4 Dec 2026 15:36:09 +0000
Message-ID: <179639847302.1420428.15817771715875539948.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201225016.62335-1-bavison@riscosopen.org>
References: <20261201225016.62335-1-bavison@riscosopen.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, bavison@riscosopen.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, akihiko.odaki@daynix.com, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Tue, 01 Dec 2026 22:50:16 +0000, Ben Avison wrote:
> Since commit 7af0c2534f4c ("KVM: arm64: Normalize cache configuration"),
> access_clidr() returns __vcpu_sys_reg(vcpu, r->reg), but the cp15_regs[]
> entry for the AArch32 CLIDR (MRC p15, 1, <Rt>, c0, c0, 1) names no
> register, so r->reg is 0 (__INVALID_SYSREG__) and a 32-bit EL1 guest
> reads 0: no caches, LoC 0. The register is trapped (HCR_EL2.TID2, or
> TID4 with FEAT_EVT), so the hardware's value never shows either. The
> AArch32 CLIDR is architecturally mapped to CLIDR_EL1[31:0], so it should
> read what the vCPU's CLIDR_EL1 holds, as 64-bit guests already do. Name
> CLIDR_EL1 in the entry, as its neighbour CSSELR does with CSSELR_EL1.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Give AArch32 guests' CLIDR reads the vCPU's CLIDR_EL1
      commit: 1eca9d70e9e04e5cbd3a9efc927013b4e94ad889

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


