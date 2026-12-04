Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398580;
	b=lGouTUJRchNGaUKZljR6p29+nU13C1C09pBhOzhehYp563Mr9fPgaLqw+njyvofHL5v2
	 RWtovXvGIHeRMlR+DH95YRCrJEFKVhd7a4Q+Z/rbYrcsl0POe+Hfv38L0PNAdJ4UueeJs
	 jODg06xSzd9zmqMIJPBzrRJPFaTJSmauxuYMv/2etV7MryFIDcIEVgMAdikoBg9qmDfke
	 Cs2HB3PgRfU5ktM2xlHCtMIka+8pbMkOsf4CjjXL8EpzLLCeSxbLA5tZrqYDdE8qauTrb
	 UjSFMLbCStq2lHTkd81XieMBOpL18N6Hbic+JCjB8VzSIpBKMXZVw53iQA7ljTYaflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398580;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=v/pIlC5ID7zKdnqwjgIg93OPHOrnI+C+37tXr/KResI=;
	b=QGFC+X19C/NtJIWdE3+EymaNqtuPXahutBcF3BIuQ+EokFzrUqs8b3S+tZNrvtcNH6+d
	 wk8vPI+BNMuXYwu0U7xm9EUibuqQ4syesk0RnpAIuI9jRdPIk6l3K44AE26AusHZ45Tfq
	 sMjWdu9uRyirwXrLYafTLGVJDktg2B4vnb5PktyFP9RutW/aK9gGb9Vmi4yJt2to5yVBJ
	 9ULkyhTLjqyqLBMA6u8I63+kDXLqMKZuAFbOWhuZrNsO74Xnl653zcIxwdp9q7uqnrHRI
	 4MKwuPHp9lK1a1P4yR0mxka5hkwmDfsdvIVnlMEMg4iD39uoGVS9GklqRIAnbmf4nCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASkWemd+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0206606A322;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASkWemd+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99AD81F0092C;
	Fri,  4 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398580;
	bh=v/pIlC5ID7zKdnqwjgIg93OPHOrnI+C+37tXr/KResI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ASkWemd+YvLMHmjOvtfdsabOtgEbOtHXfMr6ted6dq9WUAJ4VFy7uLfMy5uB5JjYv
	 2xfzNqniVNhkeeO4sHW6EQTFvuNMZUjS5Zxt5/lQ9rjPOjYgRqIxiI5llucbAEc2q9
	 7cQpT82dv04q25b4BnljCsM56t7fqrFNHpBpIIPcinOESpANKTDOLt/O3fNkRK9uvn
	 1x/QGNuVZRyUgURXJZpqR+TTSP3PpYBZkdnhQB6EYR1DnuVgpi9Ke52ICBP0NGFNvd
	 DHXbLw9mXoD+KnVGNSHFuwgz2wbuoAI2r6Z/FTo08oR5VP7k6vqYLFKJ9/mm+OZQUe
	 V/GnrPlgB88Aw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZVKc-00000007BHq-3F96;
	Fri, 04 Dec 2026 15:36:18 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
Date: Fri,  4 Dec 2026 15:36:11 +0000
Message-ID: <179639847298.1420428.11091104148713749935.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123182312.4842-1-maz@kernel.org>
References: <20261123182312.4842-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, maz@kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, dan@pereq.eu, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 23 Nov 2026 18:23:12 +0000, Marc Zyngier wrote:
> Should a guest be slightly foolish and submit a S2 TLBI with a TTL hint
> that describe a base granule size smaller than the host's page size,
> we take the resulting size at face value and feed it to the S2 unmapping
> code. Which legitimately screams about something not being page-aligned.
> 
> The architecture allows us to drop the TLBI on the floor, as we don't
> support a S2 granule size smaller than the host's page size. But it turns
> out that doing so is proving pretty hard (we call compute_tlb_inval_range
> from a number of places, none of which is amenable to an early out).
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
      commit: 8980b5ce58246e7663ac73f1ae73492da1b6d554

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


