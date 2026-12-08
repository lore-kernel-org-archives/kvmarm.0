Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740167;
	b=ZMSosSQ86NvHOiLZhzgqMN2IzMn6QUEOvm8U1ZO2dVSxE/eOKzq+wqpP/Af7moyKm/Ep
	 1seGSP0Q82kI7ZAkKZISrACaZAvYguqVcbRQSSNdWHxUMB8xpQ+iUsO6eq8eeGwpB0RNX
	 O2P2UdIH2kpO2FJjQ7Z8/hp4kwZ2hgrlpAwLm5IUtN412FgR73TLlUtNDeccEyP2WsXrh
	 gc94IRLMKOLPCYdZ8WNfHJy9cm8eXhXQcjdqjVjZ42cf/iMT5cpXvvgG7Q11uHUJl1jYQ
	 UHiHlzIYRXQi6rfAx74fMoAgFcBa6oj1kvcsstE/3RUCqKayKEwS3vGvOzgaa8tzlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740167;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=5097Wj2bmvCTmWaf0BEiAcCoBvIBgiKg29iNvvsMNW8=;
	b=lxMzAEQL8c2NNox+33jgDjgiNmz1X4q04PYVn/M69FzQTi3NIOwkY/bPAjDGC0XPjg7X
	 PCxW8+ytfRtkfdyNkDR5PDd15zBmfrvpRT22UKbtxh50+o3wdbRBIqvfq5AVjXuijBQbm
	 /km1i/9Rn6AOKUokEcTfgg8vbq/vP7b0xlybjxwqqQR+Ic7pNIoCJ0hzi6JSledLtna1S
	 1lj4MS5N3HNsk2vWoteOTslp2uy8D9YZosX65LppqF2qBnJxbt1iKk5bfMT6JvksEea3T
	 ExT/RqbsOOVXQH8fuVrzt+K0goIlk7XGiL21R3JFh5uVcJEmOSC3jQ6dMAK3PNVIL3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE0FfSjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4892F606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 14:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE0FfSjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DF71F0092B;
	Tue,  8 Dec 2026 14:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740167;
	bh=5097Wj2bmvCTmWaf0BEiAcCoBvIBgiKg29iNvvsMNW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LE0FfSjIYKuB8eQENMfcuHXHO/mLlh3TFERbP9lEVz2oX0yI8oCBvfFhKxCy/pxES
	 gZG+vP/fhIEObTso6joDYlAHi9x+gEWSTWuVcd8DjeB2wqMCARMn3a8tVPKo1T2VSY
	 QReVA1o6YAiP9haA7N642dpfUNmXmgihjEbWXXsb8ctgX0AGO1HXEXtSK7776DvwBD
	 Mps044ditoorVHgefh+68Qhv/odkk56OxTjiCLWXeV/Rq6HPxGB0hg07Hr6e2drI2q
	 mQliEy0vbr92CtxN8Z9w62IhdZoSiFM/MlWbIGxdUtkkRzg1kVp+htoCcRDC4447Fj
	 fAcsyF6iZM2rQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xawC5-00000008g0T-0osI;
	Tue, 08 Dec 2026 14:29:25 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: Re: [PATCH] KVM: arm64: Mark HACR_EL2 as non-VNCR
Date: Tue,  8 Dec 2026 14:29:21 +0000
Message-ID: <179674015578.1783272.15962633624785701686.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208141227.696880-2-kajetan.puchalski@arm.com>
References: <20261208141227.696880-2-kajetan.puchalski@arm.com>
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
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, kajetan.puchalski@arm.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Tue, 08 Dec 2026 14:12:27 +0000, Kajetan Puchalski wrote:
> HACR_EL2 is marked as a VNCR register, despite it not having a VNCR slot
> and already having a non-VNCR storage slot allocated to it.
> This results in the "bad_vncr_trap" path being hit on access.
> 
> Fix the register classification by marking it as access_rw.
> 
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Mark HACR_EL2 as non-VNCR
      commit: c7491363a8affd7bcf7db963b14e4f040f8e1511

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


