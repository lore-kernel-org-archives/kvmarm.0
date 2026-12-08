Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729184;
	b=QNmtgmZSqd1JTsdZVLcF3ofbwT5R44qpjd9AVvgLM0tOtuKJEuTX2lFPDMPs7mUfe1SZ
	 WifPV6KLFpTj4E+Xd+EfGeTg+yAMfVwILaz9x0UndfEVu8BN2uLzh4RB7ZXpBihDn0qsA
	 PlL/u+qplFiivcpbNVrtsbbPMZQud2VAp/b6WGd+ysNYEiVdKMlrizb/et2IAuebBKk2s
	 /qjLPSrCycEl1RjTP/fjLaV+QbDk/+lzrKqXq2+i4MsAjWsWBOk3Yp0WyoJGBPPzk15YA
	 LsD8bgXdzqzfLQf3fjpTRJBNHZEjQ2d3hjysdfKv9TIR0kHcWrSTuFioRe/1P1iuXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729184;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=IMuObdratN6NiZIzH+r9DSivKdKLUBWn+T3tYp3E1jc=;
	b=LhD30j4Zt1CSMrfBCFQuUjt2RyOkr3YSswHoqvRGhj+0JaBfyA1ZScRFpHaQKjtsxENu
	 Vf5oXka3Tiz9Ho5kGEt0d6ju/3xy7vD3T7MS1t7K8iwuY0Gr1w9rDZMJaSG2CFaB38OIS
	 rzPEyDKsWUeEHmRklBxX/o5IJBYyjH0dlnzkmUTOZUJ8TolqLw9iBiyi13vd7rYJwWGIr
	 n1sf9fzfNZmsqx5E/pYMXDDnmq3Uw7/MNcz4Kf+Jdakh+m/ADMzFxypmJjxiK0iC4eaMy
	 /NUkQOIZjozsLi1anHgufsYyatDBD5VWXXSs54JfVSvQ5rqXiWUJ5lNUrq3f7nCECmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWxo7l1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD98B606A333;
	Tue,  8 Dec 2026 11:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWxo7l1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4AA1F00A04;
	Tue,  8 Dec 2026 11:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729184;
	bh=IMuObdratN6NiZIzH+r9DSivKdKLUBWn+T3tYp3E1jc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZWxo7l1NAlSryV6wRAyogxHrfyyC+Lbj8T+KtWYuNNx0Wxe7uFAOK9FhZD96M6wnl
	 3NQDrpKCFlZ6pKQEkl0FeyOM0viAlfon5myzeoEZcG/EL365XgvPC6PKB4tOuyzfAz
	 LcwOGNVNQPnmKU63ZpdQSNhNhonhrSZJHjs2bZDL87Nu2djLs3gWpHs4JnetDOrQi+
	 ZvdfqU8vg40+opR0iZYQCyG8XIQ8T2vIyAdQZ4vj/+LbbZVHsZbVuUTFOSIIeTYdN5
	 eHt13sx5Z8JezSPvMMScigOpeg/XyU4Nx1PI473eDCPRI9heF+38Lq72cAVN6jD5An
	 e3nPng9W+6Sew==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xatKw-00000008c1p-2PED;
	Tue, 08 Dec 2026 11:26:22 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Fix fault reporting when the walk configuration is invalid
Date: Tue,  8 Dec 2026 11:26:18 +0000
Message-ID: <179672917121.1589750.10130052983369130190.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207124227.1569755-1-maz@kernel.org>
References: <20261207124227.1569755-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, maz@kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, dan@pereq.eu, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 07 Dec 2026 12:42:27 +0000, Marc Zyngier wrote:
> In all cases where the parameters defining a walk are invalid, the
> reported fault is at level 0, and just 0. The start level is never used.
> 
> Fix the nonsense introduced by dabf9f73fed86 ("KVM: arm64: Report faults
> from S1 walk setup at the expected start level") and stick to 0.
> 
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Fix fault reporting when the walk configuration is invalid
      commit: bdd5de47555c10470e0f708f58ef635f2c8f087f

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


