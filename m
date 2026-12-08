Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729184;
	b=CRvBzVR+/19fummhTKFAAc0DDzVsHJFbGYv+08oCewPbFz9+aoLWrNAY1JGTbaum1EX1
	 zTajN0/dlus/zWCmeW2/EqgGRDEOaz9eoNv7XNnfy8HFjLVVXf5p2S1WjJx8hpu2WTem0
	 +bYVrgGDT96KLcI06+QvOiH5xCEsmFnqysbZxSaed8R6cS/WIJpQcn/4PG5N9TS7qDa1v
	 vK33PybbQuf4JI4vqmsCMAUzKZQcWF6x1SZ6puB6FSOLGOe8Ws7dz/K9lDzt3iGl85g1x
	 p9ASeJ/PpVRsa0pBcc+Wq6ZUzCkyRjR/RGDxrgGM2E4GqLUfHmiBDwiG153Cnf19l1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729184;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=puOooluSdWCyg2tLGG/A660xBWHyc5ctANFWfjlghak=;
	b=rPdXKskScpFb/w7MKm+xuLtHq85WHLdggEvy52X+Wd+zqIDdU1+uMWEE0TOWZuL0lfp5
	 783DVNvf5B5Fnpb4mLl9d6GpEvh6PLumg0TooTHDDWZUOR4el3oq2fw2GP1LXax1O3w4f
	 L1CLV7yLTTQ4fyVCmPYl5THqEQ3tMSnGNQ8i6a+WEyTd/Qeqn3cwfzAsO4TeIPr8tsGb8
	 A6Xg9vDz/66HOK54VHp2xyEmNzTaMJEf7KR/FlcSanYeeNLqTI6Jcs5KWa1bnRaAgOpc/
	 p//f/insL2ZamuF+gUcyV2LjlSq/Z5Hij23Zfkirme3E8B/0IaWvrJ3wom+xGN732hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJn27Mst;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8E9606A31D;
	Tue,  8 Dec 2026 11:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJn27Mst
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D44D1F0092B;
	Tue,  8 Dec 2026 11:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729184;
	bh=puOooluSdWCyg2tLGG/A660xBWHyc5ctANFWfjlghak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SJn27MstbQM1kuCC9vbEWl1uSfyuJTHgSBKgNKU+uxOmPRfXedg3UkXtJZXEHJsD1
	 /QJHOP9YtNX91qMk/2hFcTSci89dYGIaJ6k/XFiWjfl5ikpjP2cLJT0UTTcI9gH6KI
	 tOMqfI5e5811kR4OrXVR2rq/DRIlq30Vg+wuLSjeJogrR3qWjYwhvMHjR/w4VjSsBb
	 oEItOSBJ/XDbRDcRXWB/hGeQCCkmb/mGtktnQTXsUSwZuPq7sQBOzSDyM3vyANb2IP
	 U08TfT5nZBlCDm0N+nQrbyFK7nQJlhrZvgugYdOuNILkns2bmjnQB3xqzZpHnoKxM/
	 zNjXwbU5GVhng==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xatKw-00000008c1p-18tR;
	Tue, 08 Dec 2026 11:26:22 +0000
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
	Dan Carpenter <dan@pereq.eu>
Cc: Karthik Bhargavan <karthik@pereq.eu>,
	=?UTF-8?q?Cl=C3=A9ment=20Blaudeau?= <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 0/5] KVM: arm64: nv: Fix AT emulation for nested virtualization
Date: Tue,  8 Dec 2026 11:26:17 +0000
Message-ID: <179672917118.1589750.5082063808378570137.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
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
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, dan@pereq.eu, karthik@pereq.eu, clement@cryspen.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, stable@vger.kernel.org, sashiko-bot@kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Wed, 02 Dec 2026 13:08:55 +0300, Dan Carpenter wrote:
> This series fixes 3 issues found by our formal analysis at Pereq and
> two extra bugs that were found during the review process.
> 
> * VMs were potentially using the TCR2 bits which weren't intended for
>   them.
> * It turns out that guests could write to the TCR2 bits even when those
>   bits are "hidden".
> * The VMID wasn't handled correctly.  Roll over could happen before or
>   during the AT execution leading to invalid results.
> * Sashiko pointed out that we need to test ->last_vcpu_ran
> * Also ensure that ->pending_unmap isn't set
> 
> [...]

Applied to fixes, thanks!

[1/5] KVM: arm64: nv: Fix AT emulation for TCR2_EL1
      commit: f888858a9b6a1409ee56ee2fc5c9aaa7023f7755
[2/5] KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
      commit: 5dad65aaafc66ecba797d09b6cbd05f48998b2ed
[3/5] KVM: arm64: nv: Update the shadow MMU's VMID for AT emulation
      commit: 838cc55b3c647bec9f604ab72e770d44db26bf18
[4/5] KVM: arm64: nv: Check ->last_vcpu_ran in __kvm_at_s1e01_fast()
      commit: 69a716894baa402b8d780ac35949182a3420f758
[5/5] KVM: arm64: nv: Check for pending unmaps in AT fast path
      commit: e409316f7bff5e6e101439727d5e080f1597f5cb

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


