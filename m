Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447345;
	b=XzfssXROzfPbtI2nmpWoUOBqVTuaIEfnd95UZzytcBjAoEnX10OQnLN237u29/PD3qKs
	 GzLdEq3/8BjUAhldg4SX6Ftw5Ri9OJsH+lPdMQ9MrtjIvb6lcwYen35lCSSrcAJe2N4O1
	 zH8do/QcM2ZqEEEHjOwZHbiaDycElBG0jffSKEENIVwes/73DHYyPyLtu/FCcXJiFA6yV
	 ZJH8d30pIfXVoXLLCQ/pkRstlazkQF1vlZATX8X5TyUrA1EXRSGbDxIQeqmphaQKUIJC6
	 TaMiC2akbu7l2TObI5dOW77ciNBmlwTehvwxFPwIDmoChjsDVw0X9bCMuUJqc/D285w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mGjOXhru9odFTFBK2/dhWOD31TTcjN8PFeBzURjp6B8=;
	b=T97Un9oe6JD8pe3tUNdWf7NnS1jcoB/kC2PGSvFa+XDxFnc+Z6S7yKhK784Ww2QvOGMi
	 DFXXeGBqiQFE5TgmPFXojGTrV6HQQCaH5DCuxuT6fnN46c233T4A1ombPYvQly6t9L1RX
	 EAZ99pWXSsijGjU3/74Ftn0LLQ38L49Oj+XpkdoKfoZdNLNH3Yx4fFxqiLgGhDaiJiaDd
	 5FAQp5Ld2dm9xACSLMLPU1qWhZ4Aqb8t9KDwmGmHZtbJKRB61Ti/gGaOdwKpf+eqIewdc
	 IEh2GUGJEwOooFyVUzfeJYieY5aYE+ItIdIsiN+wGOtbw3UZZdgB5gKBPaWMCnQaD6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoLKeTYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B92606A324;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoLKeTYA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5499F1F0156A;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447345;
	bh=mGjOXhru9odFTFBK2/dhWOD31TTcjN8PFeBzURjp6B8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aoLKeTYAqNcyrsXSiAbajmHHU3i3TTqOswtZzVybbfaF0z/PHejHWN6NG2ptngjqE
	 PdyXZu0wnGbTGd8n20iAELvpa+tYX0/AAOJqtYQNG3tt/IDDiPNe8yY6CqpAErlUbz
	 geNY0CESYI8DxD3GOv3ppY7Uu24nOuYSQh2NhxXYPvJqzFobu66dBaO+eIBF3zlqDf
	 jelmTTfizGlV9DDDx7a+Tii76qa+LLLeK3rxC2ZG6D9i4IxTRg+rsVEl6HAiEcAybH
	 0XoVMZ8FEi5PTa5hX31HlWUhD/hWmiNOJOacPfj03XKKoYOdabs8DDB0aTKcNAi8tn
	 QmYanJ9RUk71g==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Subject: Re: [PATCH v2] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
Date: Wed, 16 Dec 2026 10:55:34 -0800
Message-ID: <179744729923.1095271.3988712970485563615.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100559.1607674-1-fuad.tabba@linux.dev>
References: <20261202100559.1607674-1-fuad.tabba@linux.dev>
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

On Wed, 02 Dec 2026 10:05:59 +0000, Fuad Tabba wrote:
> KVM limits a GICv5 guest to 16 ID bits, but a userspace write to
> IRS_IDR2 accepts an ID_BITS as large as the host IRS's. Without
> two-level IST support in the host IRS, KVM backs the guest's LPI IST
> with a single kzalloc(), which warns and fails once the IST is larger
> than KMALLOC_MAX_SIZE.
> 
> Reject more than 16 ID bits. Userspace writes to IRS_IDR2 are new in
> this cycle, so no release has them.
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: gic-v5: Limit IRS_IDR2.ID_BITS to 16 bits
      https://git.kernel.org/kvmarm/kvmarm/c/1de67ce19280

--
Best,
Oliver
