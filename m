Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447346;
	b=QYhvFsGcVqOqhr2i3A2wEhGGexGci+5vVfge+y0dgoY320US02it0fL9QXQa97xsfzfx
	 jphjK0cr5NcvZNEpIAfQzoGHjp8saMctpuIVneDBWj3b78KdODKU18R+ttxT9nC1UKPPF
	 0ypENZuzCcUaZMjWp8LefkppRkVtwQtfHA9GuLSeH18Vv7HdTmSzSjgMHJ2dO+oLtcnIJ
	 RPIimv3FIDODIszy7+Z7ZRIRXhgUbOL2V3JBiUTPqkj+sXUlNPGQr/IImYfYdFSIyT82j
	 6EcsLOMBl9OkKNz+CcEa53UoG/f0f64s/NpkuhrAa/Tok/NTZ3jzWk85lywQ41TPNzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tjGOo7uCkP9+Uuxk0RNfLoV20Uwy+wcwWoUQgiEDtQM=;
	b=kMryY4NOMOpD47hzgzGs7jQ40jLG5/EK0raE+BKdZ+k6Xgt45ZilyZucss/jgx8GFpA2
	 sqMzAu7An839X9SC81o4JqYZyjWkHTVPzTMAq0bsYlKoPMbh4EBVEtAZyV7gBScY0KSuy
	 6FwEAz/P7NIxtDtCUaGZ3fEyH4UdxbYDaqXZtxpRrUo6bA6asWIzgNOOWiDLiAXyvgg+y
	 AAs9DJ2FFZMcqUuiI6yf+XSnBMGzGIugH49nnyGYgx3xLeZx9/I5oEbgCGjr804cyUWAO
	 ETwkdRU5RG1g/4vAOYcIV5wHoovFyDtGhkckLrbg/SBraDFED8zPbMRUL9i2fwykBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKi08qzB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108F7606A336;
	Wed, 16 Dec 2026 18:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKi08qzB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A53761F01562;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447345;
	bh=tjGOo7uCkP9+Uuxk0RNfLoV20Uwy+wcwWoUQgiEDtQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eKi08qzBcwKuedfxMtSoIBWSMnGYoKMVd5TIY9qYFiVohcYwmcGZobjv6J4mPJmGA
	 wh6bbh48tYJYOBDQYR/NRpoYeghdeMr+r9fy4upRIdp9F5vYdKmxHKFIqQsq29bffe
	 +auP0tbrNMkowko6iOI6OqhkS/7zp5Ih/YRa79e3NskwTFUE1joV7/pp+uPzJnfS3Z
	 at2Vz9/+U/T2Ohszr8eG1U4oeEtwDlssT/IA9K62H99cJUllDDwuhL+r+U/z85ybVX
	 o+tR63a4pSsmB4xUaKVfaFxjv231xiUbjw5opWeGialAoFbf1AACkta/E5osPOdDCJ
	 UiMofJKJ+Dmbg==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	Xi Ruoyao <xry111@xry111.site>,
	Mark Rutland <mark.rutland@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Gavin Shan <gshan@redhat.com>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] KVM: arm64: Trap guest MPAM accesses whenever MPAM is implemented
Date: Wed, 16 Dec 2026 10:55:35 -0800
Message-ID: <179744729916.1095271.7633461861020011758.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261102095656.2948964-1-fuad.tabba@linux.dev>
References: <20261102095656.2948964-1-fuad.tabba@linux.dev>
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

On Mon, 02 Nov 2026 09:56:56 +0000, Fuad Tabba wrote:
> finalise_el2_state() clears the EL2 MPAM traps on every CPU whose ID
> registers advertise MPAM once the arm64.nompam override is applied.
> KVM sets them again on guest entry only when ARM64_MPAM is set, a
> capability that also requires MPAM1_EL1.MPAMEN. Without EL3, only
> MPAM2_EL2.MPAMEN is writable, and the kernel never sets it, so
> ARM64_MPAM stays clear and so do the traps. A guest can then access
> MPAM0_EL1, MPAM1_EL1, MPAMSM_EL1 and MPAMIDR_EL1 while its
> ID_AA64PFR0_EL1.MPAM reads 0.
> 
> [...]

Applied to next, thanks!

[1/1] KVM: arm64: Trap guest MPAM accesses whenever MPAM is implemented
      https://git.kernel.org/kvmarm/kvmarm/c/ffaa603e82b2

--
Best,
Oliver
