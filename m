Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325433;
	b=HDvqFXiu4XVAIeupJSvc017cemo8kC3pIDsSMauuQ1Ofd6xF8/fcCie+xVK/oAHgqqkV
	 V2hdoRVBWCg8bUVsbB1cCdkBNNxqkAY4KAPNxV7zBBnZxNocDZN62Ry50NThckHdOoaA1
	 FsewcVu4YU4gZsBxUj099iPxID7V/xbi9XDEB5aNrO8eBHBjtKQm3rg00LG3NPuPdR0/D
	 dNTrQ0UGOle2eLMlYgHjFY/R3kzaSgl4guH7RBu9lbfwqdI3XoLG+EUbaBONF/yfojETd
	 f+s4mSGh2nF4NRnmZd3zfzZcnLmTpTZ9z1wi9NbOj6osYqVLCq3HI4JEjvEAOst7avw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xD1o2XWm8SSoGzT3UGzI6GPzmNJNozMUriq2tTRm6Yc=;
	b=AGm+4RKc9ri9Lr8f39zjKqUHRv2onRJg01EQuYq1DNHIVnJ59UGlwUCLQE1EKG8qr3RW
	 RFKbkb5RaPry8UoFZT5Ho7ZB0/uttfSu74TCsoLwpbfC0x8BgwXlnS4lGVpzeCiamexEo
	 621HWS8ejEbJ+EyznCVR8EyakrHRoK5rshS90boyZf4SOSqtylKjbtsVanfRRn5xrqYx0
	 RUfPF6ZsMxaRYLgpiBttECkKWecIU8DjTGP8ldR+BwfbFSYoxEUM+g2SS7vy9emm83sYy
	 t8+SRZmBrq7pGhImFCf7H/c7TY1ISNRJfgilWNmhfNJhtlUsItKkMAo/NujdZYUYcxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBbjXdzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849E5606A339;
	Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBbjXdzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242D51F000C2;
	Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325433;
	bh=xD1o2XWm8SSoGzT3UGzI6GPzmNJNozMUriq2tTRm6Yc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBbjXdzKPN/vHdQwvsfku8NBZ1dmwNOq5Y+6aRhN1kMK4lseq4dzS8hEClAWWSl/P
	 toNUxFTfUhtlfadAOs+Kz0A8S3AexKCRZYI2JNlmpsHwh8twkVLTHvurEdDz52/OTc
	 oO3Hgv2hu67915DKvmmNQ8LL7DlyH9eZdoqPt6Mlo1eQWlVFYuj7qhiWMD5ZZ9P6fk
	 dZO8+07oUDjrwhX6wHqj87YP3AVhDe6cjZit1Nw2I9ECsgeYa0w/gay1Bw6q0MtNSA
	 OXA7pCj+DP25IAz0dqXBhwNBpP6KXeQBUIsh7yfbO26tdUz8EuMj5fanZ+GREV02nM
	 l7WNCSl5FmPjg==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/20] KVM: arm64: Support debug, SVE, MOPS, PIE/POE, FPMR and more in protected VMs
Date: Thu,  3 Dec 2026 11:17:09 -0800
Message-ID: <179632542472.3552036.11886443959641062020.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125153911.106793-1-fuad.tabba@linux.dev>
References: <20261125153911.106793-1-fuad.tabba@linux.dev>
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

On Wed, 25 Nov 2026 15:38:51 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Replaced the #ifdef around the feature map check with a WARN_ON().
>     (Oliver)
>   - Added two fixes, for ptrauth and MTE_frac.
>   - Added a patch advertising GICv3 to protected VMs on GICv5 hosts with
>     legacy support.
>   - Small fixes and tidying up.
>   - Rebased on 7.4-rc3.
> 
> [...]

Applied to next, thanks!

[01/20] KVM: arm64: Only allow ptrauth for a pVM on a system with full ptrauth
        https://git.kernel.org/kvmarm/kvmarm/c/2fd2922fdee3
[02/20] KVM: arm64: Don't advertise the host's MTE_frac to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/7e4a8a052dca
[03/20] KVM: arm64: Add support for self-hosted debug in protected guests
        https://git.kernel.org/kvmarm/kvmarm/c/58d79dd9465b
[04/20] KVM: arm64: Remove redundant kern_hyp_va() calls from the pKVM FP sync
        https://git.kernel.org/kvmarm/kvmarm/c/8b0a748fd77c
[05/20] KVM: arm64: Allocate a protected vCPU's SVE state at EL2
        https://git.kernel.org/kvmarm/kvmarm/c/519564804338
[06/20] KVM: arm64: Advertise ID_AA64ZFR0_EL1 to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/91cdc4713519
[07/20] KVM: arm64: Allow protected VMs to use SVE
        https://git.kernel.org/kvmarm/kvmarm/c/b392ae1e6e0a
[08/20] KVM: arm64: Move the VM's FGU initialisation into config.c
        https://git.kernel.org/kvmarm/kvmarm/c/c29cb4ccaff9
[09/20] KVM: arm64: Report an incomplete feature map with WARN_ON()
        https://git.kernel.org/kvmarm/kvmarm/c/65ad4563a9e7
[10/20] KVM: arm64: Advertise the GICv3 CPU interface to protected VMs on GICv5
        https://git.kernel.org/kvmarm/kvmarm/c/8cf89af48b12
[11/20] KVM: arm64: Compute a protected vCPU's fine-grained traps at EL2
        https://git.kernel.org/kvmarm/kvmarm/c/ca70fa1b7012
[12/20] KVM: arm64: Advertise TCR2, SCTLR2, S1PIE and S1POE to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/f86efe1a5948
[13/20] KVM: arm64: Advertise MOPS to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/5961edbcd41b
[14/20] KVM: arm64: Advertise FPMR to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/18a0ea374f01
[15/20] KVM: arm64: Advertise HBC, CLRBHB, RPRFM, CSSC and LUT to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/00739eec7bd1
[16/20] KVM: arm64: Advertise FAMINMAX, LSFE, LSUI and FPRCVT to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/b57890ba90e2
[17/20] KVM: arm64: Advertise AFP and RPRES to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/56d559112d97
[18/20] KVM: arm64: Advertise ECBHB, TIDCP1, TTST and LVA to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/aedbf47a0f29
[19/20] KVM: arm64: Advertise FP8 and F16MM to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/ad9e3c1d576e
[20/20] KVM: arm64: Advertise ECV, HAFT and ETS3 to protected VMs
        https://git.kernel.org/kvmarm/kvmarm/c/ab27a8e29a98

--
Best,
Oliver
