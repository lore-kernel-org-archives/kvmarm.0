Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893180;
	b=mT+1akKwfWR7HNtgZlLaxsEX8V0F5UstbdL7AMXT3Cdg7NG4c36I1NErryvPkF9rnq7q
	 x3EBexeCfwyIPe1zfhXE4ACdKIIYlaJP8Nrwd5BD2RVUyWuPmZzQQeGRx7QWi+tvnxgku
	 X9bimRtumAr593d84+XFEPIl0eGGOHGHCmu/BJTsMYy2FH+jdOge1qFL1ENPimA4QthZj
	 h8laJs+0KsvDeKN4f9RC64zgYz7SSk/EHM5QJSJ/3bUtlX0zXbS9RydgSsHMFyLT19RyE
	 d9yzohMfjBoy9y7VxKx3J0ioBJMXw1Mdm2UX+5abtlBbiu6VEKM3gdTil/gdGvih+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IDauWOOxgT8IpURFehiqEYrKIbUMQg4Ek8jsBlFSYnA=;
	b=1u3S6CUESehlrddsSlIgt4677EmRRhwWss4tT0w2zoNAeWoEOGxK+6zFZnrO4VNg4Vdv
	 UOcprB/JvexjDHsPX2drolXo+L1k9fdRUIFUmjJW3Xy45WDYATDxIyCfemWbt9soil2sg
	 GgFa6OcWNieiXjkVBYfmlaIMAuy+O6h7YmAZyeCMjTuBrgf1LvHe0GnMPgnxDHBM3DWuT
	 dddl+GSDJc4fj60RTvmU2pVrkpmk4o8ZaAkmOCSE/0mdxk23Qdo+B1s9mA2IN6+fqUP9o
	 IqvsnArTy3uy8gxqx87qrhoOdNBu9tX2bE1evJLF2v0Z0qujeCVzppkmlEW9oAZvY+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfSxFSp+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5385B606A6A7;
	Thu, 10 Dec 2026 08:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XfSxFSp+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39BA1F00936;
	Thu, 10 Dec 2026 08:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893180;
	bh=IDauWOOxgT8IpURFehiqEYrKIbUMQg4Ek8jsBlFSYnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XfSxFSp+IhriiF8Bbf/HGJZzZ9M/Jb6fatjO6B7Do1pu+DJ3N+7WQ3XPlP7txT7Tl
	 jZPiQpD7IKyXyrV3qiJjBh6XKgMv91pVbEQsIc4uzdfPNzP7x+0ajTnl5lESG6wCDI
	 438+W8t1eimwIxRcpH4YVwsG9YDabPfGW1zrH84dvUuWT9G7R1dx5U6tAuTJvIyHdT
	 pupIgyUmxXM2rE2sLy05Jnsl+xUZpm7ZcJFBFDEEkaetQK1yt6jHd4Uu1B2ETzx5At
	 RJ264ooEza5lOwJDQzW42kDo0A8lgA5o7SdVy1LSF8As9Uus/UosgCkTxttGYz/EUJ
	 U8FZFL34HXQOQ==
Message-ID: <sashiko-outbox-260603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261210083513.2257593-15-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-15-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:59:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: selftests: missing ENOSYS skip in test_process_vm_readv()
--

commit 1516118dc9565b6d589fb91bf33fbac4b64bd1c3
Author: Fuad Tabba <fuad.tabba@linux.dev>

KVM: arm64: selftests: Add pkvm_isolation host-access test

This commit adds a KVM arm64 selftest exercising host accesses (read/write,
MADV_DONTNEED, munmap, process_vm_readv, and a non-protected VM) against a
protected VM's private memory.

> diff --git a/tools/testing/selftests/kvm/arm64/pkvm_isolation.c b/tools/t=
esting/selftests/kvm/arm64/pkvm_isolation.c
> new file mode 100644
> index 0000000000000..f4dcfa8bbc1b9
> --- /dev/null
> +++ b/tools/testing/selftests/kvm/arm64/pkvm_isolation.c

[ ... ]

> +static void test_process_vm_readv(void)
> +{
> +	u64 buf[2] =3D { HOST_VAL, HOST_VAL };
> +	struct iovec local =3D { .iov_base =3D buf, .iov_len =3D sizeof(buf) };
> +	struct kvm_vcpu *vcpu;
> +	struct iovec remote;
> +	struct kvm_vm *vm;
> +	struct ucall uc;
> +	ssize_t ret;
> +	int i;
> +
> +	vm =3D vm_create_with_data(&vcpu);
> +	vcpu_run(vcpu);
> +	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_SYNC);
> +
> +	remote =3D (struct iovec){ .iov_base =3D addr_gpa2hva(vm, DATA_GPA), .i=
ov_len =3D sizeof(buf) };
> +	ret =3D process_vm_readv(getpid(), &local, 1, &remote, 1, 0);
> +	TEST_ASSERT_EQ(ret, sizeof(buf));

[Severity: Low]
Should test_process_vm_readv() skip the subtest when process_vm_readv() fai=
ls
with ENOSYS?

process_vm_readv() is gated by CONFIG_CROSS_MEMORY_ATTACH, which is optional
and not enabled in tools/testing/selftests/kvm/config.  When it is disabled,
TEST_ASSERT_EQ() aborts the entire test binary and prevents the remaining
host_np_vm_on_private subtest and ksft_finished() from running.

Checking for ret =3D=3D -1 && errno =3D=3D ENOSYS, freeing the VM with
kvm_vm_free(vm), and calling ksft_test_result_skip() with a reason string
would let the remaining subtests finish cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083513.2257=
593-1-fuad.tabba@linux.dev?part=3D14
