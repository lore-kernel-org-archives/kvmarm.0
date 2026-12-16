Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447345;
	b=HSJKwBrrMMo2WW8cnlTFkgEYOzse05LM4m6r3WekVuNVxrDZkAtBCbfLIdd/N59L1lS1
	 WkKK1nBBK+0hW6nRu5+15Vv8RmWhOxpxdUV9DuujWRmXCX+wpXdvua4p2QX90+1jiO5MX
	 yvIYtesnUnif4fQ0K6SqgQQBDxgy+fcBzQ/+NGVh7viZp52RTSpwuUCUYVvBq2Bx6mIzX
	 ijfZJ8KyaohwkOPi5DHhThVfizNOoD1LVPdvr+nMqa5M7VuJDB44JGM/VxZZjUwI3EhQp
	 6NOoLPeqy7qfLLw8j1DcjuJeL/LDnGZNSDJk44gopTr+83AckF35lFGRSZfLSdDSBwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P6bPhe+mffMf7dFHiEZ7NphowxkIOGZwM85wXF7ffHs=;
	b=HdnGy3gLflEbI0rb5T9+aFty0dmOH0SB6fcchKKX5EreRF9uqAxUDbaBg3D/La8p1Rl/
	 iPWnYfHX2DUHOv+Q2tH6crqNIgCBCsbGl46boSmYXEoOcK8Thly8eMQTNgicMZ5gfQD9n
	 i3hG3f584osHrftQV1sLeJ0hZ6FsOASjXMqlhzVjiJYAaRSGnVMwPZZ9ioBucTCXraZR5
	 HMl9kzOoOy5o9XzV0WkOGta8K8pxiWYJpAFirEQyj6eswAJH68zHpbEGqymDaLwsfTCir
	 Z8HqJuPMnUOCo/fKCmt8wAQx5hAWlx/yjhn+dfmBirmz0ODfOoQwxTaxF0Y64NXLbsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw5G1XSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAE4606A329;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jw5G1XSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3CC1F01569;
	Wed, 16 Dec 2026 18:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447345;
	bh=P6bPhe+mffMf7dFHiEZ7NphowxkIOGZwM85wXF7ffHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jw5G1XSmXbls4sDWewUw7MggbQKqpljRvyWhTm+eSIfo4FzJG2Ng38+7ZposA/k6n
	 AHI8mRA5DvvRV6pqIznMdRqcKXVs4VxBELU+2hS5zVBjQe0or4sSRfYQbWjcAe6QkL
	 BWq/fpbFto4jaqHh4+ZjrcoK7fAnK6FwShJa9jmKYcPGKuiC0x27KJ6BSjOv+g4gJ8
	 gHaIUXCIVa3V9vK0yuAcDKgJtPmHg+jv6LMxI7HR3jDqBt9ADywbaINDLVtymSgd2n
	 yFBUwz0Xf6FCdmM+2GEw7EmxQoSxyQ8B1aNEwCe1q9I4YQSEP5ngaO28f21VSo/S+D
	 7GRvOwVCtj4ig==
From: Oliver Upton <oupton@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] KVM: arm64: Fixes for a vCPU caught in a disallowed AArch32 mode
Date: Wed, 16 Dec 2026 10:55:33 -0800
Message-ID: <179744729930.1095271.4225586812413016149.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208084618.2006915-1-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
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

On Tue, 08 Dec 2026 08:46:14 +0000, Fuad Tabba wrote:
> Changes since v1 [1]:
>   - Kill the VM if a guest enters AArch32 when it isn't allowed. (Marc)
>   - New patches to kill a protected VM in that case as well.
> 
> If a guest enters AArch32 when it isn't allowed, KVM lets the VMM
> initialize the vCPU again. With NV, that can free the VNCR page that
> the virtual timer still reads. This series kills the VM instead.
> 
> [...]

Applied to next, thanks!

[1/4] KVM: arm64: Kill the VM if a guest enters AArch32 when it isn't allowed
      https://git.kernel.org/kvmarm/kvmarm/c/53dedc90e151
[2/4] KVM: arm64: Remove AArch32 from the host's view of protected VMs
      https://git.kernel.org/kvmarm/kvmarm/c/a8cd5754a3ca
[3/4] KVM: arm64: Update the host's copy of a protected vCPU's mode on every exit
      https://git.kernel.org/kvmarm/kvmarm/c/2ae542c224d1
[4/4] KVM: arm64: Use the VM's ID_AA64PFR0_EL1 to check if AArch32 is allowed
      https://git.kernel.org/kvmarm/kvmarm/c/e07fdc67ceba

--
Best,
Oliver
