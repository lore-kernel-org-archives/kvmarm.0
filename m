Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325433;
	b=MjrxJ9oitL6p28zlKiAYwJOtosh4AYNGzCwHRteRlNL9PKUbhtCGbkwZd9aQqH0wb8RV
	 n+YFGafFaz8bS44wan2lFRzWZY+/Qi3wX+xg19cin9ODeIGyWiUeITSMmAtuLf6uQ/OGb
	 mYypCSfHM8AeVbsywfikIYOSE8RWkS7QHn/fgcCBmQXgGajnmhtIcpJLN8A3QyiAHYjO+
	 QwU/U8UTe3KN0wXTYDbiP4MTFlyCm6By1Ax0hManFa7BatJQrlqfi4mk+DDjoBKLGV/WR
	 wOxoIxNtlYDSw47V/JaP/X+69VpKHSY2khNlBHoeVRbp6iXXZDWMjN0O1/tJndUAeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=52hchswAo65qlhYe4LZZnSoiakA8uFU3ctPUqKuUHsQ=;
	b=cXlnD13dPUDZ55HRD5Xag9IFTxMmm2Cox+Fy8akjRV6oR4rDx8kBVeyIPQnzIyInmp5T
	 dLSRPiYzFOyuqe78oqKFdquf3dl8rQEaFyD9OKVflMA0WIYqM+Lg5oy8fpRrNQsRg2ghz
	 5gWYgkJWPuFuH2+Ga5AfO0jndSD1Yw/yfSptN37UPMUnP3vcnkOW1nhp9j49j6YzFeLaS
	 BN6T6BbYwJsgD1gyDexWw2xsxP4V+cNj3qSG7Ty/7A63IZ4+TnlQCi9PrQH8BYH06Vh9b
	 /qkA8Wp6Lvys2jxqRkdNlskx/6tvDgai9uxoEuq7XKwEMbK4xvUfbCv5E2JZ+g9YtNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8rydnSV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC63A606A681
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8rydnSV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF811F00936;
	Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325433;
	bh=52hchswAo65qlhYe4LZZnSoiakA8uFU3ctPUqKuUHsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l8rydnSVAOY8ybqz6DtEDgStGtXjfmJf6ERQ1IR9+aYxOb7QY9WdOF8rwUAYYp0aC
	 9LSpktKoi6eN3auY/oT/CtNyQUVjSvRmhOmiRWemv+pW/5ZS/kfP3otJRnazILfjCj
	 omnKSX9n7JUYx6oK7j4zsWaSdI71Eb4TaRIOqOjGPh9hOktlQIR2gfc6hiNpeIYFs8
	 9GSOGCWlKpGTd/nm5bqduD2G5SuHOaft9ztdU47S+4NgSiIvO5mM5tw/3MnbJ2SEPe
	 GLVTninfRRJofI5Isi/mamDUj10oUR1ahbQhqyrSY214E71Fthz6i8wOp3JYTZu87F
	 SaJZaTVHnyY3Q==
From: Oliver Upton <oupton@kernel.org>
To: maz@kernel.org,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Vincent Donnefort <vdonnefort@google.com>
Cc: Oliver Upton <oupton@kernel.org>,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	kernel-team@android.com,
	fuad.tabba@linux.dev,
	qperret@google.com
Subject: Re: [PATCH v2 0/5] KVM: arm64: pkvm: Extend hypervisor entering tracing reasons
Date: Thu,  3 Dec 2026 11:17:10 -0800
Message-ID: <179632542469.3552036.7290238768801470399.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261104140612.137869-1-vdonnefort@google.com>
References: <20261104140612.137869-1-vdonnefort@google.com>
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

On Wed, 04 Nov 2026 14:06:07 +0000, Vincent Donnefort wrote:
> This series makes the hyp_enter event more detailed by adding a "from="
> field and by using the ESR class when relevant. This is interesting for
> example to know when the guest has exited for an HVC.
> 
> Speaking of HVCs, protected VMs issue an HVC to share memory with the
> host. Without this memory sharing, it is impossible to get logs. So if
> for any reason it fails, debugging is quite cumbersome. Add a specific
> guest_hvc event that will give even more details than hyp_enter
> provides.
> 
> [...]

Applied to next, thanks!

[1/5] KVM: arm64: Add missing exception classes to kvm_arm_exception_class
      https://git.kernel.org/kvmarm/kvmarm/c/a5ae562e4ca5
[2/5] KVM: arm64: Use HYP_REASON_ERET_HOST on trace_hyp_exit from PSCI_CPU_ON
      https://git.kernel.org/kvmarm/kvmarm/c/dae4367bd9a1
[3/5] KVM: arm64: Add ESR class to the hyp_enter hyp event
      https://git.kernel.org/kvmarm/kvmarm/c/54570d08cc29
[4/5] KVM: arm64: Add guest_hvc hyp event
      https://git.kernel.org/kvmarm/kvmarm/c/172bf4e12f61
[5/5] KVM: arm64: Add host_hvc hyp event
      https://git.kernel.org/kvmarm/kvmarm/c/faa023639b95

--
Best,
Oliver
