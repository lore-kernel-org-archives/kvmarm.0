Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984649;
	b=FC/rgJ+oAMbLmrc6tp/7N28ZVuH2B5Xbk/zfj+TL4z0guzdySCxykcGXwHK22vnOHIrl
	 HvYEQVDJUk+5pBedSu1M7bJ1mTucVIRF7nJd8jWTG59CLbTXuQfei6mvOLtlvONLJl3Ke
	 KDKPpm1MstQzRL+jq/PMBlTATVI04tjAP/vFNpPShTeklV0IRwf1fqKDSJPvJjLkqYLsz
	 34e9XusYUkvFyO1S//NmyY4de05ZnOIb7ESHTIMoRjPHMDFj3wbAzrTn5oONwbRZDr5sv
	 R5oFcUnMlLUR+rg9LaSg70HQ6CZv7WlH/An60WULQB/FAriX9mVtJMSEFM5pNxxHVyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984649;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=l1GllIrY9Cc2/mnAILh8h4VTEZFuQxlkUN6uRWMlTHM=;
	b=VcK5gF67Gk3ln7jdc/3jNRZMojeb73Rr/Gt+1HW/JIYforH3gmV5WDZjPZvzPi6uN4aP
	 45ct7GFN2383K8tcNoSjaKTiRD9sQ06TDx7ygrKghwiaMZVxzI0NaVbYffZEqNGyLraVS
	 /YQuJ4jWkma1TaZig3ds5QtdB4q1lkAQ1ws71jx4uSlweoNWP5oedGxBT6VdKiwd+gE7U
	 6YYRwHcw1IiWPQ6wKz/xwMYShTsmSPQ3ph20Eak3wFOrJDQTLrNLRncUZGYlgkjVM/FmL
	 gpo6D95Qh2E59eXI07uKLyFSF44Ax2yGsuaCehaNFRwRw/ygazBp7ezHonZJwFxFC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idCNNVtC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D367C606A31A;
	Fri, 11 Dec 2026 10:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idCNNVtC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8CAA1F0093B;
	Fri, 11 Dec 2026 10:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984649;
	bh=l1GllIrY9Cc2/mnAILh8h4VTEZFuQxlkUN6uRWMlTHM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=idCNNVtCpcKpZePI3TO0Ptj1r7GKhnKPIR0t81DV1klb73a42ms5WII77TZzx9FYy
	 MgZ5EjFliuPmLtrmYa1H+tJ+KnuEMiDJtItnZia+2cvPs6mD0gCIgyR4sS8lAH3jhm
	 wQJT8fTjMVCKUJiNM243MWL64Cg77sqPHh/Bp07hOO1FtvifwG/V4GonWPcwzyGWM6
	 xg68Yz5RYxwuacZTyriau+OSYETE3Af4IUdjHOx/5d5ZuMVOgDKWnhDJdue87B/PWn
	 AL23nSAliBxw4bUsmsHmxFo6Fs7PLTHe+8caJuKeCCJPikDkut8MP3T7Re4+JuelD4
	 ZJeVE68O7L0LA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxnL-0000000A3gj-3J4t;
	Fri, 11 Dec 2026 10:24:07 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>
Subject: Re: [PATCH] KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes
Date: Fri, 11 Dec 2026 10:23:57 +0000
Message-ID: <179698462856.2285069.5549234774707230597.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210144152.3588019-1-fuad.tabba@linux.dev>
References: <20261210144152.3588019-1-fuad.tabba@linux.dev>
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
X-SA-Exim-Rcpt-To: oupton@kernel.org, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, seiden@linux.ibm.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, ljs@kernel.org, kajetan.puchalski@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Thu, 10 Dec 2026 14:41:52 +0000, Fuad Tabba wrote:
> KVM's walk of an L1 guest's stage-2 tables returns 1 for a fault. An
> invalid VTCR_EL2.SL0, an out of range T0SZ and a descriptor that KVM
> can't read return -EFAULT instead. For those, KVM never retires an
> AT S12E{0,1}{R,W}, so the guest executes it forever, and on an L2 abort
> KVM injects a fault into L1 and then returns -EFAULT from KVM_RUN. KVM
> also WARNs each time check_base_s2_limits() fails, and the T0SZ range
> check leaves the syndrome at 0, an Address size fault.
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: nv: Return 1 for every stage-2 walk fault the guest causes
      commit: 8f63cf574140f465da4888f7c89e38e1d03c2389

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


